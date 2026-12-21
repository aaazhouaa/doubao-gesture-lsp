# 2.1.10 变更记录：修复小窗无效、应用列表不全、重复的“选择应用”按钮

版本 `2.1.10`（`versionCode 20020`），签名证书与 2.1.8/2.1.9 相同，可直接覆盖安装。

## 1. 小窗不生效（ColorOS 忽略普通应用的 windowingMode）

现象：设置“小窗口模式”后下滑打开应用仍是全屏。

原因：ColorOS 对 `ActivityOptions#setLaunchWindowingMode()` 做调用方校验——普通应用（含输入法进程）传 `windowingMode=100` 会被接受但不生效，只有 shell / root 身份才真正进入小窗。

修复：`AppLauncher` 改为两条策略，按顺序尝试：

| 顺序 | 策略 | 说明 |
| --- | --- | --- |
| 1 | root shell | `su -c "am start --windowingMode <mode> -a android.intent.action.MAIN -c android.intent.category.LAUNCHER -n <pkg>/<activity>"`；若该 ROM 的 `am` 不支持 `--windowingMode`，再试 `cmd activity start-activity --windowingMode <mode> -n <component>` |
| 2 | direct | 原 2.1.9 路线：`ActivityOptions.makeBasic()` + `setLaunchBounds()` + 反射 `setLaunchWindowingMode()` |

两者都失败时回退普通全屏启动。`su` 可用性首次检测后缓存（`su -c id -u`），启动在后台线程执行，不阻塞输入法。

设置页新增「测试启动」按钮（立即按当前配置启动一次）与能力提示（检测到 root / 未检测到 root）。

## 2. 应用列表只显示部分应用

现象：选择器里缺失很多已安装应用。

原因：Android 11+ 包可见性——设置页运行在豆包输入法进程内，只能看到宿主声明可见的包。

修复：新增模块进程内的 `AppListProvider`（`android:process=":applist"`），模块 APK 声明 `QUERY_ALL_PACKAGES`：

- Provider 端在模块自己的进程里 `queryIntentActivities(MAIN + LAUNCHER)`，返回 `_id / label / pkg / icon(PNG blob)`，结果带缓存
- 设置页通过 `content://work.doubao.gesture.applist/list` 读取完整列表，后台线程加载、对话框显示“正在加载应用列表…”，加载完成显示“共 N 个应用”
- Provider 不可用时回退到进程内查询

## 3. 重复的“选择应用”按钮

按键配置对话框原先自带一个「选择应用」（写入自定义指令框 `app:<包名>`），与新增区块里的按钮重复。已从 `SwipeSettingsUI.showKeyConfigDialog` 删除原按钮，只保留「打开应用」区块中的按钮（写包名 + 联动切换动作 + 小窗模式）。自定义指令输入框保留，仍可手输 `app:<包名>`。

## 代码改动

| 文件 | 改动 |
| --- | --- |
| `app/src/main/java/work/doubao/gesture/runtime/AppLauncher.java` | 增加 root shell 启动策略、`hasRoot()`、`capabilityHint()` |
| `app/src/main/java/work/doubao/gesture/runtime/AppListProvider.java` | 新增：模块进程应用列表 Provider |
| `app/src/main/java/work/doubao/gesture/runtime/AppPicker.java` | 改为 Provider 优先 + 后台异步加载 + 状态提示 |
| `app/src/main/java/work/doubao/gesture/runtime/AppLaunchSettings.java` | 新增「测试启动」按钮与 root 能力提示 |
| `app/src/main/AndroidManifest.xml` | `QUERY_ALL_PACKAGES` + `AppListProvider`（`:applist` 进程） |
| `runtime-src/swipe/SwipeSettingsUI.smali` | 删除原「选择应用」按钮，保留 `AppLaunchSettings.addSection` 注入 |
| `tools/build-swipe-dex.py` | 同步该 smali 补丁 |
| `app/build.gradle` / `tools/sign-release.ps1` | 版本 2.1.10 |

## 验证

- `swipe.dex` 重新汇编（392,676 字节），已确认 `showKeyConfigDialog` 不再引用 `AppPickerClick`，`addSection` 保留
- 单测、`assembleRelease`、`zipalign -c -v 4`、`apksigner verify`（v2/v3）通过
- APK 内 `QUERY_ALL_PACKAGES`、`AppListProvider`（`:applist`）、`swipe.dex` 与源码一致

## 真机注意

- root shell 策略首次执行会触发 Magisk/KernelSU 授权弹窗，需要给「豆包输入法」授予 root
- 没有 root 的设备仍会全屏打开（设置页会明确提示）
- 装完需强停豆包输入法并重新打开设置页
