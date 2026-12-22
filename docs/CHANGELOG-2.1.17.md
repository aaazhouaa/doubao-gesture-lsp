# 2.1.17 变更记录：自定义下滑指令 app: 适配小窗模式 + 小窗说明文字标红

版本 `2.1.17`（`versionCode 20027`），签名证书不变，可直接覆盖安装。

## 1. 自定义下滑指令 app: 现在也走小窗

### 现象

在「键 M 设置」的「自定义下滑指令（多条用 ;; 分隔）」里填 `app:com.resukisu.resukisu`，
下面的「小窗口模式」选「小窗模式」后，下滑依然是全屏启动（看不见的包甚至打不开）。

### 根因

`SwipeManager.handleSwipe` 里自定义指令优先：只要 `swipe_custom_command_<键码>` 不是 `none`，
就走 `FunctionManager.executeCustomCommand(String)` → `executeSingleCustomCommand` 的 `app:` 分支。
这个分支还是供体旧实现：`getLaunchIntentForPackage(pkg)` + `Context.startActivity(intent)`，
**不经过 `AppLauncher`，也从不读同键的 `swipe_open_app_act_<键码>` / `swipe_open_app_mode_<键码>`**，
所以「小窗口模式」对自定义指令完全不起作用。

### 改动

- `SwipeManager.handleSwipe`：自定义指令调用改为重载 `executeCustomCommand(Ljava/lang/String;I)V`，把当前键码 `v2` 一并传入。
- `FunctionManager`：新增 `executeCustomCommand(String, int)` 重载（原单参重载保留并委托 `-1`，供 CustomToolbar 的 `cmd:` 按钮使用）；
  `executeSingleCustomCommand` 增加键码参数。`app:` 分支改为：
  `AppLaunchSettings.actKey(键码)` / `modeKey(键码)` → `SwipeManager.getConfigValue` →
  `AppLauncher.launch(context, pkg, activity, modeSpec)`。
  与「打开应用」动作共用同一条启动链（模块进程 LaunchReceiver → root shell → ActivityOptions 小窗 → 可见性兜底）。
  包名仍取 `app:` 后面的文本，不要求填写「应用包名」输入框。
- `tools/build-swipe-dex.py`：新增 `CUSTOM_COMMAND_WINDOW_PATCHES`，在 `apply_app_launch_patches` 之后调用，
  从供体 1.5.6 原始 smali 全量重建时同样可复现本次补丁。

## 2. 小窗说明文字改为红色

`AppLaunchSettings.addSection` 的「未检测到 root：…」能力提示与「若部分应用打不开，请给…授予悬浮窗权限…」
两段说明文字由灰色 `Color.rgb(108,116,128)` 改为 `Color.RED`（见截图红框处），更醒目。
顶部「打开应用」提示追加一句：`「自定义下滑指令」里的 app:<包名> 命令也使用这里的小窗模式。`

## 验证

- `swipe.dex`：392,768 字节，SHA-256 `5316AEF32E11A6FDA5E9416FC118FAE7795402B3F78AEB2CBB47CFD5859DC0A4`
- 单测 18/18 通过；`assembleRelease`、`zipalign -c -v 4`、`apksigner verify`（v2/v3，证书 SHA-256 `53e7b4c9…a7e8`）通过
- dexdump 确认新增 `executeCustomCommand(Ljava/lang/String;I)V`、`executeSingleCustomCommand(Ljava/lang/String;I)V`，
  `app:` 分支引用 `AppLaunchSettings.actKey/modeKey` 与 `AppLauncher.launch(Context,String,String,String)`
- APK：`dist/DoubaoGestureLSP-2.1.17.apk`，242,456 字节，SHA-256 `28D60B630A92EA57724C76A244AB02E4EBA1FF54F6212ACBA30FEFC9A356C33B`
