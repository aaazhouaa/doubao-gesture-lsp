# 豆包下滑手势 2.1.16 维护手册

> 当前版本：`2.1.16` / `versionCode 20026`，包名 `work.doubao.gesture`。
> 目标：官方豆包输入法 `1.5.10`（`com.bytedance.android.doubaoime` / `100510012` / `arm64-v8a`）。
> 本手册是 `docs/MAINTENANCE-2.1.8.md` 的增量：2.1.8 基础部分（Hook 顺序、键位捕获、触摸状态机、锚点体检、安全清单）未变，仍照旧查。
> 本版新增的是 **2.1.9 → 2.1.16 的「下滑打开应用 + 小窗」** 全套实现。

## 0. 一页速查：下次更新构建

| 项 | 值 |
| --- | --- |
| 源码目录 | `C:\Users\Administrator\Desktop\豆包下滑LSP源码\DoubaoGestureLSP` |
| 本版备份 | `..\backups\DoubaoGestureLSP-2.1.16-source.zip`、`..\backups\DoubaoGestureLSP-2.1.16.apk` |
| 发布脚本（单测+构建+签名） | `powershell -NoProfile -ExecutionPolicy Bypass -File tools\sign-release.ps1` |
| 重建 `swipe.dex`（runtime-src → dex） | `powershell -NoProfile -ExecutionPolicy Bypass -File tools\build-dex.ps1` |
| 一步重构建 | `powershell -NoProfile -ExecutionPolicy Bypass -File tools\rebuild.ps1`（先 build-dex 再 sign-release） |
| JDK | `D:\Android\Android Studio\jbr`（JDK 25） |
| Gradle | `D:\tools\gradle\gradle-9.3.0\bin\gradle.bat` |
| Android SDK | `C:\Users\Administrator\AppData\Local\Android\Sdk`（build-tools 37.0.0） |
| smali 汇编器 | Gradle 工程 `%TEMP%\doubao-smali-runner`（build-dex.ps1 首次自动创建；依赖 `com.android.tools.smali:smali:3.0.10`，需联网一次） |

### 0.1 改一版的标准顺序

1. **改版本**：`app/build.gradle` 的 `versionCode`（+1）/`versionName`，以及 `tools/sign-release.ps1` 的 `$version`，保持一致。
2. **改 smali**：编辑 `runtime-src/swipe/*.smali` → `tools\build-dex.ps1` 重新汇编到 `app/src/main/resources/swipe.dex`（会打印新 SHA-256）。
3. **构建签名**：`tools\sign-release.ps1`。中文路径时脚本会自动 `robocopy` 镜像到 `D:\DSH-gongzuo\DoubaoGestureLSP`（ASCII），在那里跑 `:app:testDebugUnitTest :app:assembleRelease`，zipalign + apksigner，最后把 `dist\DoubaoGestureLSP-<version>*` 复制回本目录 `dist\`。
4. **从供体重建（只在换输入法版本时才需要）**：`python tools\build-swipe-dex.py --smali-dir <供体>\smali_classes4\swipe --target-public <目标>\res\values\public.xml --smali-runner <smali-runner> --java <java.exe> --out app\src\main\resources\swipe.dex --stage runtime-src`
   —— 2.1.9 起脚本内已有 `APP_LAUNCH_PATCHES` / `OPENAPP_METHOD` 常数，从原始供体重建会一并应用「打开应用」的全部 smali 补丁。找不到锚点会显式报错（不会静默产出坏 dex）。
5. **备份**：`backups\` 下放 APK、干净源码 zip、CHANGELOG、MAINTENANCE，并更新 `SHA256SUMS.txt`。
6. **发布**：GitHub `main` push → 建 tag `v<version>` + Release → 上传 APK（`releases/assets?name=`）；注意用 UTF-8 字节发 JSON（PowerShell `Invoke-RestMethod` 默认编码会把中文变成 `?`）。

### 0.2 本版校验值（2.1.16）

```text
APK SHA-256        AAE1D7B0BCD1AC87273D9A95202B82A4DD989ED1DBC61F54B3477BA834246587
swipe.dex SHA-256  353D77D4C1954B967CA547119F29EB873FDC404B1B8FC016A23FFAA8057D7B47
signing-cert SHA-256 53e7b4c9a76b4fa767c8d1596aadab54b3d5d276ecf2e14596b98d105c25a7e8
swipe.dex          392,780 字节 / 286 个类
```

同签名（`keystore/doubao-gesture-release.jks`，绝不提交/不进源码包）可直接覆盖 2.1.8 安装。

## 1. 2.1.9 → 2.1.16 改动总览：下滑「打开应用」

动作表第 22 项 **`openapp`**（显示名「打开应用」）。下滑某个键 → 启动该键配置的应用；`小窗口模式` 可设「不使用小窗（全屏打开）」或「小窗模式」。

### 1.1 配置键（`SharedPreferences("swipe_preferences")`，全字符串）

| 键 | 含义 |
| --- | --- |
| `<键码>` | 动作，值 `openapp`（0-based 索引 21，`ACTION_COUNT=0x16`） |
| `swipe_open_app_pkg_<键码>` | 应用包名（`none` 视为空） |
| `swipe_open_app_act_<键码>` | 启动 Activity 的全名（`ResolveInfo.activityInfo.name`，选应用时写入） |
| `swipe_open_app_mode_<键码>` | `off` = 全屏；`auto` = 按 ROM 自动取窗口模式；历史遗留具体数值（如 `100`）按 `auto` 处理 |

`SettingsAugment.isSwipeKey` 已加前缀 `swipe_open_app_`（备份/恢复会带上这三类键）。`KeyConfigSaveClick` 保存 pkg/mode/act；`KeySwipeConfigSaveClick`（清除）把三者写回 `none`。改包名输入框会清 `activityName`（`TextWatcher`）。

### 1.2 设置页（「打开应用」区块）

`SwipeSettingsUI.showKeyConfigDialog` 里，原来自带的「选择应用」按钮已删（2.1.10）；在「自定义下滑指令」下方注入：

```
AppLaunchSettings.addSection(context, keyCode, parentLinearLayout, actionSpinner)
```

区块内容（`AppLaunchSettings.java`）：标题「打开应用」+ 说明 + 行（包名 EditText + 「选择应用」按钮 → `AppPicker.show`）+ 「小窗口模式」Spinner（2 项：`不使用小窗（全屏打开）` / `小窗模式`）+ 「测试启动」按钮（`AppLauncher.launch(context, pkg, activity, mode)`）+ `capabilityHint()` 文本（root 探测）+ 「授予悬浮窗权限」按钮（`ACTION_MANAGE_OVERLAY_PERMISSION` `package:work.doubao.gesture`）。
`SwipeSettingsUI.clearStaticRefs()` 末尾调 `AppLaunchSettings.release()`。

### 1.3 应用列表：四条通道（`AppPicker.show(Context, EditText, PickedCallback)`）

Android 11+ 包可见性：豆包输入法进程看不到大部分包，所以**列表与启动都改由模块自己的进程（`QUERY_ALL_PACKAGES`）完成**。加载在后台线程，状态栏会写来源。

| 顺序 | 通道 | 实现 |
| --- | --- | --- |
| 1 | **模块推送** | 宿主 `sendBroadcast(ACTION_DUMP, component=.runtime.AppListReceiver, FLAG_INCLUDE_STOPPED_PACKAGES, reply_to=宿主包名)`；模块 `:applist` 进程 `queryIntentActivities(MAIN+LAUNCHER)` 后逐条 `sendBroadcast(ACTION_ITEM, setPackage(host))`（label/pkg/activity/icon 的 byte[]）→ 最后 `ACTION_DONE(count)`；宿主用 `registerReceiver(..., RECEIVER_EXPORTED)` 收集，`CountDownLatch` 等 8s |
| 2 | root 文件 | `AppLauncher.runSuCommand("am broadcast --include-stopped-packages ... -a DUMP_APPS; 循环等 /data/data/work.doubao.gesture/files/applist.json; cat")` → 解析 JSON（含 activity） |
| 3 | ContentProvider | `content://work.doubao.gesture.applist/list`（列：`_id,label,pkg,icon(blob),activity`）；仅当宿主看得见模块包时可用 |
| 4 | 本进程 | `queryIntentActivities`（受可见性限制，兜底；状态栏会提示「本进程受限」） |

关键教训（2.1.13）：**模块包从未启动过时处于 stopped 状态，广播与 Provider 都拉不起来** → 触发广播必须带 `FLAG_INCLUDE_STOPPED_PACKAGES` / `am broadcast --include-stopped-packages`。2.1.13 曾加过 `WakeActivity` 拉界面，2.1.14 已删除（会拉起模块主程序），不要恢复。

`AppListReceiver` / `AppListProvider` 均在 `:applist` 进程；`AppListReceiver.FILE_PATH = /data/data/work.doubao.gesture/files/applist.json`。

### 1.4 启动链（`AppLauncher.launch(Context, pkg, activity, modeSpec)`）

> 入口：`swipe.FunctionManager.OpenApp(I)V`（读 `swipe_open_app_pkg_/act_/mode_` 后四参调用 `AppLauncher.launch`）。
> `SwipeManager.handleSwipe(III)`：`locals 3`；`move v2, p0` 保存键码，动作为 `openapp` 时走 `FunctionManager.OpenApp(v2)` + `keyboardJniStopInputAndCommitPinyin()`，否则原 `handleAction(p0)`。

`AppLauncher.launch` 在 `doubao-app-launch` 线程里按优先级：

1. **`LaunchReceiver`（模块 `:applist` 进程，2.1.16 新增，首选）**：
   `context.sendOrderedBroadcast(ACTION_LAUNCH, component=.runtime.LaunchReceiver, extras: pkg/activity/mode)` → `LaunchReceiver` 在模块进程构建 Intent（显式 `ComponentName(pkg, activity)` → `getLaunchIntentForPackage(pkg)`）→ mode>0 用 `AppLauncher.buildFreeformOptions(context, mode)` → `startActivity(intent[, options])` → 结果码 `RESULT_OK=1` / `RESULT_FAILED=0` 回传（4 秒超时）。
   **后台启动豁免**：模块 manifest 加了 `SYSTEM_ALERT_WINDOW`；设置页「授予悬浮窗权限」按钮直达。没授 → 日志 `module launch failed`。
2. **`launchInternal`（宿主进程兜底）**：
   - `resolveComponent(context, pkg, activity)`：activity 优先；否则 `getLaunchIntentForPackage(pkg).getComponent()`；都可能为 null
   - a) `hasRoot()`（`su -c id -u` 缓存）且 component 非空 → `startViaShell`：mode>0 用 `am start --windowingMode <mode> -a MAIN -c LAUNCHER -n pkg/cls`、`cmd activity start-activity --windowingMode <mode> -n ...`；mode=0 用普通 `am start -n`。输出含 `Starting: Intent|Starting activity` 视为成功
   - b) 显式 `ComponentName` + `startWithMode`（不查 PackageManager，绕开可见性）
   - c) `getLaunchIntentForPackage(pkg)` + `startWithMode`（旧路径，仅可见包）
   - d) root `monkey -p <pkg> -c android.intent.category.LAUNCHER 1`
   - 全失败 → toast「无法打开应用：pkg」+ 日志 `launch failed for pkg`
3. **小窗**（`AppLauncher.buildFreeformOptions(Context, int)`，public）：
   `ActivityOptions.makeBasic()` → `setLaunchBounds(Rect)`（宽×0.73、高×0.62、居中，读 `getResources().getDisplayMetrics()`）→ 反射 `ActivityOptions#setLaunchWindowingMode(int)`（先 `VMRuntime.getRuntime().setHiddenApiExemptions(new String[]{"Landroid/app/"})`）→ `toBundle()`。
   厂商窗口模式（`detectMode()`，按 `Build.BRAND`/`Build.MANUFACTURER`）：ColorOS/realme UI/OnePlus/OPPO=**100**；HyperOS/MIUI/OriginOS/vivo=5；Flyme=11；MagicOS/EMUI=102；AOSP=5。`resolveMode(spec)`：`off|none|空`→0 全屏；`auto`→detectMode()；其它数字→该值。
   **ColorOS 只认 shell/root 身份的 windowingMode**，普通应用传 100 会被接受但全屏 → 靠上面 1、2a 的 `su am start --windowingMode` 才能真小窗。

### 1.5 清单 / 权限（AndroidManifest.xml）

```xml
<uses-permission android:name="android.permission.QUERY_ALL_PACKAGES" />
<uses-permission android:name="android.permission.SYSTEM_ALERT_WINDOW" />
<provider  android:name=".runtime.AppListProvider" android:authorities="work.doubao.gesture.applist" android:exported="true" android:process=":applist" />
<receiver  android:name=".runtime.AppListReceiver" android:exported="true" android:process=":applist">
    <intent-filter><action android:name="work.doubao.gesture.action.DUMP_APPS" /></intent-filter>
</receiver>
<receiver  android:name=".runtime.LaunchReceiver" android:exported="true" android:process=":applist">
    <intent-filter><action android:name="work.doubao.gesture.action.LAUNCH" /></intent-filter>
</receiver>
```

`app/build.gradle` 的 `lint { disable 'BlockedPrivateApi', 'PrivateApi' }` 是必须的（反射 `setLaunchWindowingMode` 的 lint 误报，targetSdk 35）。

### 1.6 新增 Java 类（`app/src/main/java/work/doubao/gesture/runtime/`）

| 类 | 作用 |
| --- | --- |
| `AppLauncher.java` | 窗口模式检测/解析、`buildFreeformOptions`、`launch`（模块广播→root→显式组件→launcher intent→monkey）、`hasRoot()`、`capabilityHint()`、`runSuCommand(cmd, timeout)` |
| `AppLaunchSettings.java` | 设置区块，键名 `pkgKey/actKey/modeKey(int)`、`currentPkg()`、`currentActivity()`、`currentMode()`、`release()` |
| `AppPicker.java` | 应用选择对话框（4 条列表通道 + 搜索 + 状态栏来源）；`PickedCallback.onPicked(pkg, activity)` 回传 activity |
| `AppListReceiver.java` | `:applist` 进程枚举全部可启动应用：推送 ACTION_ITEM/ACTION_DONE + 写 applist.json |
| `AppListProvider.java` | `:applist` 进程的 ContentProvider（列 `_id,label,pkg,icon,activity`） |
| `LaunchReceiver.java` | `:applist` 进程的 ordered 广播接收器：`startActivity` 启动（含小窗），回结果码 |

### 1.7 smali 改动（`runtime-src/swipe/`）

| 文件 | 改动 |
| --- | --- |
| `FunctionManager.smali` | `ACTION_COUNT` 0x15→0x16；`<clinit>` locals 22→23，加 `const-string v22, "openapp"`，数组 `{v1..v21}`→`{v1..v22}`，DISPLAY_NAMES 加 `"\u6253\u5f00\u5e94\u7528"`；文件末尾新增 `OpenApp(I)V`（.locals 4） |
| `SwipeManager.smali` | `handleSwipe(III)` `.locals 2`→3；`move v2, p0`（343 行前）；`openapp` 分支 → `FunctionManager.OpenApp(v2)` + `keyboardJniStopInputAndCommitPinyin()` + `goto :goto_2`，否则原 `handleAction(p0)`（标签 `:cond_openapp_plain`） |
| `SwipeSettingsUI.smali` | `showKeyConfigDialog` 的 `new-array v7, v6` 前 `const/16 v6, 0x16`；删原「选择应用」Button 块（2.1.10）；在 `.line 4718` 前插 `invoke-static {v0,v1,v2,v4}, Lwork/.../AppLaunchSettings;->addSection(...)`；`clearStaticRefs` 加 `AppLaunchSettings.release()` |
| `SwipeSettingsUI$KeyConfigSaveClick.smali` | `onClick` 开头（`.line 468`）保存 pkg/mode/act（调 `AppLaunchSettings.pkgKey/currentPkg/modeKey/currentMode/actKey/currentActivity` + `SwipeManager.saveSwipeConfig`） |
| `SwipeSettingsUI$KeySwipeConfigSaveClick.smali` | `onClick` 清除 pkg/mode/act（写 `"none"`）；`.locals 1`→2 |
| `tools/build-swipe-dex.py` | 新增 `OPENAPP_METHOD` 与 `APP_LAUNCH_PATCHES`（上述 5 个文件的锚点旧→新），`apply_app_launch_patches(name, text)` 在 `SwipeSettingsUI` 特判之后调用；缺锚点 `SystemExit` 报错 |

### 1.8 日志关键字（`adb logcat -s DoubaoGesture`，全部走 `Bridge.log/logError`）

```
app list dumped: N apps, replyTo=<host>
push app list: ...
root app list: N apps / no output
provider app list: ...
local app list: N apps
module launch <pkg> / module freeform launch <pkg> mode=100
module launch failed <pkg> / module launch: timeout
freeform(direct) launch ...
shell: am start ... => Starting: Intent
```

`Bridge.logError` 也会把最后一条错误留在 `Bridge.diagnostics()`。

## 2. 失效速查（「打开应用」相关）

| 现象 | 优先检查 |
| --- | --- |
| 列表里只有一小部分应用 | 状态栏来源是否「本进程（受可见性限制）」→ 四条通道都失败：确认安装后**强停豆包输入法**再开设置页；看 `app list dumped:` 日志是否存在（模块进程是否被拉起）；模块包是否 stopped（2.1.13 的 STOPPED 教训：要 `FLAG_INCLUDE_STOPPED_PACKAGES`） |
| 能选但打不开（旧 2.1.14） | 2.1.15 已修：列表通道带 `activity` 并写入 `swipe_open_app_act_<key>`；升级后必须**重新选一次应用** |
| 升级 2.1.16 后打不开 | 是否已授「悬浮窗权限」（`SYSTEM_ALERT_WINDOW`）——没有授权 → `module launch failed ... SecurityException`；用「测试启动」按钮看日志 |
| 小窗不生效（全屏） | ColorOS 只认 `su am start --windowingMode`；确认「豆包输入法」已被授予 root（不是模块本身）；`hasRoot()` false → capabilityHint 会说「未检测到 root」 |
| 小窗全屏 | mode 是否 `auto` 且 ROM 识别表命中（detectVendorName）；`buildFreeformOptions` 是否返回 null（看 `setLaunchWindowingMode not found` / `setLaunchBounds rejected`） |
| 「选择应用」重复按钮 | 2.1.10 已删原 Button；若又出现，说明 `showKeyConfigDialog` 的补丁没应用（旧 dex 缓存？`clearStaticRefs`） |
| 设置页崩溃 | `AppLaunchSettings.addSection` 的调参（v0=context, v1=keycode, v2=LinearLayout, v4=Spinner）；null 检查 |
| 备份恢复后打开应用配置丢失 | `SettingsAugment.isSwipeKey` 是否含 `swipe_open_app_` 前缀（2.1.9 已加） |

## 3. 不要做的事（补充 2.1.8 手册）

- 不要恢复 `WakeActivity` / `startActivity(WakeActivity)`：会拉起模块主界面（2.1.14 已删）。用 `FLAG_INCLUDE_STOPPED_PACKAGES`。
- 不要在输入法进程里用 `getLaunchIntentForPackage` / `queryIntentActivities` 当作主路径——包可见性不认 LSPosed 的 root。两者只能兜底。
- 不要让应用列表/启动退回只在宿主进程做；**模块 `:applist` 进程 + 广播**才是可靠路径。
- 不要用 PowerShell `Invoke-RestMethod -Body <hashtable>` 直接发中文 JSON（默认不是 UTF-8 → GitHub 上中文变 `?`）；先 `[Text.Encoding]::UTF8.GetBytes($json)`。
- 不要把 `backups/`、`dist/`、`keystore/`、`local.properties` 打进源码 zip 或提交。
