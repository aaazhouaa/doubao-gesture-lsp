# 2.1.12 变更记录：应用列表新增“模块推送”通道 + 来源诊断

版本 `2.1.12`（`versionCode 20022`），签名证书不变，可直接覆盖安装。

## 问题

2.1.11 之后应用列表仍然不全。上一版两条通道都可能失效：

| 通道 | 失效原因 |
| --- | --- |
| root 文件 | 未给输入法授予 root 时直接跳过；`su` 授权被拒、模块进程被拦截或文件路径异常时无输出 |
| ContentProvider | 宿主进程看不见模块包时 Provider 调不通 |

两者都失败时静默回退到进程内查询，而进程内查询受包可见性限制，只剩一小部分应用——用户看不到任何提示。

## 改动

### 1. 新增“模块推送”通道（免 root、不依赖包可见性）

点「选择应用」时：

```
宿主 sendBroadcast(显式 ComponentName → 模块 AppListReceiver, reply_to=宿主包名)
  └─ 模块进程（有 QUERY_ALL_PACKAGES）枚举全部可启动应用
       └─ 逐条 sendBroadcast(ACTION_ITEM, setPackage(宿主))：label / pkg / icon(PNG)
       └─ 最后 sendBroadcast(ACTION_DONE, count)
宿主动态注册的 BroadcastReceiver 收集条目（RECEIVER_EXPORTED）
```

广播投递按包名定向，**不受包可见性限制**，也不需要 root。

### 2. 加载优先级

| 顺序 | 通道 | 说明 |
| --- | --- | --- |
| 1 | 模块推送 | 最多等 8 秒 |
| 2 | root 文件 | `su` 触发 dump + `cat`，最多等 40 秒 |
| 3 | Provider | 旧通道 |
| 4 | 本进程 | 兜底，受可见性限制 |

### 3. 来源诊断（界面可见）

对话框顶部状态栏现在会写明来源：

- `共 N 个应用（来源：模块推送）` — 完整列表
- `共 N 个应用（来源：root）` — 完整列表
- `共 N 个应用（来源：Provider）` — 通常完整
- `共 N 个应用（本进程（受可见性限制），列表可能不全，需要给输入法授予 root）` — 通道全部失败

同时日志（`adb logcat -s DoubaoGesture`）会输出：

```
app list dumped: 312 apps, replyTo=com.bytedance.android.doubaoime
push app list: no items (finished=false)
root app list: no output
provider app list: null cursor
local app list: 47 apps
```

## 代码改动

| 文件 | 改动 |
| --- | --- |
| `AppListReceiver.java` | 新增 `reply_to` 推送（`ACTION_ITEM` / `ACTION_DONE`），保留写文件 |
| `AppPicker.java` | 动态注册 receiver 收集推送；四级通道串行回退；状态栏显示来源 |
