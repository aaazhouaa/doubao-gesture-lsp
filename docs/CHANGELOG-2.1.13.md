# 2.1.13 变更记录：修复模块包处于 stopped 状态导致应用列表通道全部失效

版本 `2.1.13`（`versionCode 20023`），签名证书不变，可直接覆盖安装。

## 根因

状态栏显示「本进程（受可见性限制）」说明四条通道全部失败，最可能的原因是**模块 APK 处于 stopped 状态**：

- LSPosed 模块安装后通常从未被启动过（用户只在 LSPosed 里勾选作用域）
- Android 规定：**stopped 状态的包收不到广播、也不会被拉起 Provider**（自 Android 3.1 起）
- 于是：推送广播被丢弃、ContentProvider 无法启动、root 通道里的 `am broadcast` 同样无效
- 最终静默回退到进程内查询 → 只能看到输入法可见的那部分应用

补充说明：LSPosed 自身的 root 身份**不会**传递给宿主进程。模块代码注入在豆包输入法进程里执行，
该进程是普通应用 UID；Android 11+ 的包可见性由 system_server 按**调用方 UID** 过滤，
所以输入法进程怎么调 `queryIntentActivities` 都只能看到自己声明可见的包。
「给输入法授予 root」指的是在输入法进程里执行 `su` 时，Magisk/KernelSU 授权给「豆包输入法」这个应用。

## 改动

| 改动 | 说明 |
| --- | --- |
| 新增 `WakeActivity` | 透明、立即 finish 的 Activity，唯一作用是把模块包从 stopped 状态拉出来 |
| 推送通道 | 触发广播加 `FLAG_INCLUDE_STOPPED_PACKAGES`；发送前先显式 `startActivity(WakeActivity)`（免 root 解除 stopped） |
| root 通道 | 命令改为先 `am start -n work.doubao.gesture/.runtime.WakeActivity`，再 `am broadcast --include-stopped-packages …`，然后等待并 `cat` JSON |
| 状态栏 | 回退到本进程时提示改为：「请先点一次桌面上的『豆包下滑手势』图标，再重新打开本对话框；或给『豆包输入法』授予 root」 |

## 手动验证（零成本）

1. 点一次桌面上的「豆包下滑手势」图标（打开模块设置页）——这一步就会解除 stopped 状态
2. 回到输入法 → 按键配置 → 选择应用
3. 状态栏应显示「来源：模块推送」或「来源：root」

## 日志

`adb logcat -s DoubaoGesture`：

```
wake module failed: ActivityNotFoundException   ← 宿主看不见模块包
app list dumped: 312 apps, replyTo=...          ← 模块进程被拉起并枚举完成
push app list: no items (finished=false)        ← 推送没收到
root app list: no output / 312 apps
provider app list: null cursor
local app list: 47 apps
```
