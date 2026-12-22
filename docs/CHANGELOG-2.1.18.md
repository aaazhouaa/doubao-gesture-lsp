# 2.1.18 变更记录：裸 URI 自定义指令（aitoolbar://scan 等）适配小窗模式

版本 `2.1.18`（`versionCode 20028`），签名证书不变，可直接覆盖安装。

## 1. 问题

自定义下滑指令里填 `aitoolbar://scan` 这类不带前缀的裸 URI 时，`FunctionManager.executeSingleCustomCommand`
的 URI 分支仍旧是供体实现：`Intent.parseUri(...)` → `addFlags(FLAG_ACTIVITY_NEW_TASK)` → `Context.startActivity(Intent)`。
它不读 `swipe_open_app_mode_<键码>`，也不经过 `AppLauncher` 的小窗启动链，所以「小窗口模式」选「小窗模式」后依然全屏。

## 2. 改动

- `FunctionManager.executeSingleCustomCommand` 的 `:cond_2c`（裸 URI 分支）改为：
  `AppLaunchSettings.modeKey(p1)` → `SwipeManager.getConfigValue` → `AppLauncher.launchUri(context, uri, modeSpec)`。
  原来那段 `Intent.parseUri` + `startActivity` 由 `AppLauncher.launchUri` 内部接管。
- `AppLauncher` 新增 `launchUri(Context, String, String)`：与 `launch(Context, String, String, String)` 同构——
  先发 ordered broadcast 给模块进程 `LaunchReceiver`（新增 `EXTRA_URI`），失败再走进程内：
  `Intent.parseUri(uri, 0)` + `FLAG_ACTIVITY_NEW_TASK` → `startWithMode`（`buildFreeformOptions` 的 `ActivityOptions`）→ 普通 `startActivity`。
  root 可用时先试 `am start --windowingMode <mode> -a android.intent.action.VIEW -d '<uri>'`
  （以及 `cmd activity start-activity --windowingMode ...`）。
  新增 `launchUriViaModule` / `launchUriInternal` / `startViaShellUri`；`LaunchReceiver.start` 支持 `EXTRA_URI`。
- `tools/build-swipe-dex.py`：新增 `URI_COMMAND_WINDOW_PATCHES` 与 `apply_uri_command_window_patches`，
  在 `apply_custom_command_window_patches` 之后应用（从供体重建可复现）。
- 其余 `app:` 小窗、`text:` / `sh:` / `ai:` / `key:` 等分支不变。

## 3. 验证

- `swipe.dex`：392,760 字节，SHA-256 `DA74402957D681BA84772708C0557FAB8175CD87F7DA1CA69808C544200E1396`
- 单测 18/18 通过；`assembleRelease`、`zipalign -c -v 4`、`apksigner verify`（v2/v3）通过
- dexdump：`executeSingleCustomCommand(Ljava/lang/String;I)V` 的 URI 分支引用
  `AppLauncher.launchUri(Context,String,String)`；`AppLauncher` 类含 `launchUri` 方法
- APK：`dist/DoubaoGestureLSP-2.1.18.apk`，246,552 字节，SHA-256 `5E84B89F639BC525E9F9948897803F6C5C5B654E0296E2F554BD2C54724FF3B5`
