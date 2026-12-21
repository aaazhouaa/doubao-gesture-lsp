# 2.1.9 变更记录：下滑打开应用 + 小窗

版本 `2.1.9`（`versionCode 20019`），签名证书与 2.1.8 相同（SHA-256 `53e7b4c9…a7e8`），可直接覆盖安装。

## 新增功能

下滑动作表新增第 22 项 **`openapp`（打开应用）**：下滑某个按键即启动该键配置的应用，并可选择以小窗（自由窗口 / 浮窗）方式打开。

### 设置页

每个按键的配置对话框（9 键与 26 键共用）在“选择应用”按钮下方新增“打开应用”区块：

| 控件 | 说明 |
| --- | --- |
| 应用包名输入框 | 可手输包名，如 `com.tencent.mm` |
| 选择应用 | 弹出可搜索的已安装应用列表（图标 + 名称 + 包名），选中后自动把动作切换为“打开应用” |
| 小窗口模式 | 不使用小窗（全屏打开） / 自动检测（按 ROM 判定） / 自定义窗口模式 |
| 自定义窗口模式 | 窗口模式数值输入，仅在“自定义”时显示 |

### 运行时

| 配置键 | 含义 |
| --- | --- |
| `<键码>` | 动作，`openapp` |
| `swipe_open_app_pkg_<键码>` | 目标应用包名 |
| `swipe_open_app_mode_<键码>` | `off` 全屏 / `auto` 自动检测 / 具体窗口模式数值 |

备份与恢复已覆盖 `swipe_open_app_*`（`SettingsAugment.isSwipeKey`）。

### 小窗实现

与微信输入法下滑模块同一路线：

1. `ActivityOptions.makeBasic()`
2. `setLaunchBounds()`：宽 × 0.73、高 × 0.62、居中
3. 反射调用隐藏 API `ActivityOptions#setLaunchWindowingMode(int)`，调用前通过 `VMRuntime.setHiddenApiExemptions(["Landroid/app/"])` 解除隐藏 API 限制
4. `startActivity(intent, options.toBundle())`；任一步失败（ROM 不支持、方法不存在、被拒绝）自动回退为普通全屏启动

厂商窗口模式取值（按 `Build.BRAND` / `Build.MANUFACTURER` 判定）：

| ROM | 模式值 |
| --- | --- |
| ColorOS / realme UI / OnePlus / OPPO | 100 |
| HyperOS / MIUI / OriginOS / AOSP | 5 |
| Flyme | 11 |
| MagicOS / EMUI | 102 |

## 代码改动

| 文件 | 改动 |
| --- | --- |
| `app/src/main/java/work/doubao/gesture/runtime/AppLauncher.java` | 新增：厂商检测、freeform 选项构建、启动与回退 |
| `app/src/main/java/work/doubao/gesture/runtime/AppLaunchSettings.java` | 新增：按键对话框内的“打开应用”区块、键名、读值 |
| `app/src/main/java/work/doubao/gesture/runtime/AppPicker.java` | 新增：可搜索的应用选择对话框 |
| `app/src/main/java/work/doubao/gesture/runtime/SettingsAugment.java` | 备份键集合加入 `swipe_open_app_` |
| `runtime-src/swipe/FunctionManager.smali` | 动作表 +1（`openapp` / 打开应用），新增 `OpenApp(I)V` |
| `runtime-src/swipe/SwipeManager.smali` | `handleSwipe` 动作分支识别 `openapp` 并传入键码 |
| `runtime-src/swipe/SwipeSettingsUI.smali` | 动作下拉 21 → 22 项；注入 `AppLaunchSettings.addSection`；`clearStaticRefs` 释放引用 |
| `runtime-src/swipe/SwipeSettingsUI$KeyConfigSaveClick.smali` | 保存包名与小窗模式 |
| `runtime-src/swipe/SwipeSettingsUI$KeySwipeConfigSaveClick.smali` | “清除”同时清掉包名与小窗模式 |
| `tools/build-swipe-dex.py` | 从供体重建时应用同样的补丁（`APP_LAUNCH_PATCHES`） |
| `app/build.gradle` | 版本 2.1.9；lint 关闭 `BlockedPrivateApi` / `PrivateApi` |

## 验证

- `swipe.dex` 由 `runtime-src` 重新汇编（smali 3.0.10），392,728 字节；`FunctionManager.ACTION_COUNT = 22`，`openapp` 分支、`OpenApp(I)V`、`addSection`、`currentPkg/currentMode`、`release` 均已在 dex 中确认。
- `:app:testDebugUnitTest` 通过；`assembleRelease` 通过；`zipalign -c -v 4` 与 `apksigner verify`（v2/v3）通过。
- APK 内 `swipe.dex` 与源码目录 `app/src/main/resources/swipe.dex` 字节一致；`classes.dex` 含 `AppLauncher` / `AppLaunchSettings` / `AppPicker`。

## 未验证

本机没有 Android 设备，小窗的真实启动效果（尤其是各 ROM 对 `setLaunchWindowingMode` 的接受情况）需要在真机上确认；若某 ROM 拒绝该模式，手势会自动回退为全屏启动，不会失效。
