# 豆包下滑手势 · 独立 LSPosed 模块 2.1.22

面向**官方豆包输入法 `1.5.10`（versionCode `100510012`，`com.bytedance.android.doubaoime`）**的独立 LSPosed 模块，包名 `work.doubao.gesture`。模块不修改官方 APK，不依赖修改版输入法的 `libdbi.so` / `liblsplant.so`。

当前版本 `2.1.22`（`versionCode 20032`）：支持 9 键（T9）与 26 键的上滑/下滑配置；下滑动作 **「打开应用」** 可选小窗启动；**「自定义下滑指令」的 `app:<包名>` 与裸 URI（如 `aitoolbar://scan`）也使用同键的小窗口模式**（2.1.17/2.1.18）；小窗能力/悬浮窗说明文字为红色；「选择应用」的「本进程受限」提示文字为红色；设置页底部「检测更新」卡片（「检查更新」+「GitHub」双按钮，网页跳转检测，无 API 限流）。

## 交付物

| 文件 | 说明 |
| --- | --- |
| [Releases](https://github.com/screaminrain/doubao-gesture-lsp/releases) | 已签名发布 APK（同签名可覆盖安装旧版） |
| [app/src/main](app/src/main) | 模块源码、入口、纯 Java 原生桥替代层、内嵌运行时 |
| [runtime-src/swipe](runtime-src/swipe) | 适配官方 1.5.10 的 286 个运行时类（smali 源码，可直接汇编） |
| [tools/build-swipe-dex.py](tools/build-swipe-dex.py) | 从供体 1.5.6 原始 smali 重建 `swipe.dex`（自动应用九键恢复、音效删除、宿主适配、打开应用补丁） |
| [tools/check-target-anchors.py](tools/check-target-anchors.py) | 输入法升级后的 24 项 Java/Manifest/资源/native 静态锚点体检 |
| [tools/sign-release.ps1](tools/sign-release.ps1) | 单测、release 构建、zipalign、签名、验签脚本 |
| [tools/build-dex.ps1](tools/build-dex.ps1) | runtime-src → `app/src/main/resources/swipe.dex` 一键重汇编（自动建 smali-runner） |
| [tools/rebuild.ps1](tools/rebuild.ps1) | 一键：build-dex + sign-release |
| [docs/CHANGELOG-2.1.22.md](docs/CHANGELOG-2.1.22.md) | 2.1.22：修复旧版检测更新 HTTP 403（GitHub API 限流） |
| [docs/CHANGELOG-2.1.21.md](docs/CHANGELOG-2.1.21.md) | 2.1.21：检测更新卡片文案与双按钮改版 |
| [docs/CHANGELOG-2.1.20.md](docs/CHANGELOG-2.1.20.md) | 2.1.20：设置页底部「检测更新」（GitHub Releases，无需自建服务器） |
| [docs/CHANGELOG-2.1.19.md](docs/CHANGELOG-2.1.19.md) | 2.1.19：应用选择器「本进程受限」提示文字标红 |
| [docs/CHANGELOG-2.1.18.md](docs/CHANGELOG-2.1.18.md) | 2.1.18：裸 URI 自定义指令（aitoolbar://scan 等）适配小窗模式 |
| [docs/CHANGELOG-2.1.17.md](docs/CHANGELOG-2.1.17.md) | 2.1.17：自定义下滑指令 app: 适配小窗模式 + 小窗说明文字标红 |
| [docs/CHANGELOG-2.1.16.md](docs/CHANGELOG-2.1.16.md) | 2.1.16：改由模块进程启动应用（含 WeType_Unique 实现分析） |
| [docs/CHANGELOG-2.1.15.md](docs/CHANGELOG-2.1.15.md) | 2.1.15：修复“列表里的应用启动失败” |
| [docs/CHANGELOG-2.1.13.md](docs/CHANGELOG-2.1.13.md) | 2.1.13：修复模块包 stopped 状态导致应用列表通道全失效 |
| [docs/CHANGELOG-2.1.12.md](docs/CHANGELOG-2.1.12.md) | 2.1.12：应用列表“模块推送”通道 + 来源诊断 |
| [docs/CHANGELOG-2.1.11.md](docs/CHANGELOG-2.1.11.md) | 2.1.11：小窗选项精简 + root 通道应用列表 |
| [docs/CHANGELOG-2.1.10.md](docs/CHANGELOG-2.1.10.md) | 2.1.10：修复小窗不生效、应用列表不全、重复按钮 |
| [docs/CHANGELOG-2.1.9.md](docs/CHANGELOG-2.1.9.md) | 2.1.9：新增下滑「打开应用」动作与小窗启动 |
| [docs/MAINTENANCE-2.1.22.md](docs/MAINTENANCE-2.1.22.md) | 2.1.22 维护手册：检测更新 HTTP 403 修复 |
| [docs/MAINTENANCE-2.1.21.md](docs/MAINTENANCE-2.1.21.md) | 2.1.21 维护手册：检测更新卡片改版 |
| [docs/MAINTENANCE-2.1.20.md](docs/MAINTENANCE-2.1.20.md) | 2.1.20 维护手册：检测更新（GitHub Releases） |
| [docs/MAINTENANCE-2.1.19.md](docs/MAINTENANCE-2.1.19.md) | 2.1.19 维护手册：应用选择器受限提示标红 |
| [docs/MAINTENANCE-2.1.18.md](docs/MAINTENANCE-2.1.18.md) | 2.1.18 维护手册：裸 URI 小窗适配 |
| [docs/MAINTENANCE-2.1.16.md](docs/MAINTENANCE-2.1.16.md) | 2.1.16 维护手册：一页速查（下次更新构建）、打开应用/小窗改动、失效速查 |
| [docs/MAINTENANCE-2.1.8.md](docs/MAINTENANCE-2.1.8.md) | 2.1.8 基础维护手册：代码地图、下次升级适配流程、安全清单、失效速查 |

校验值（2.1.22）：

```text
APK SHA-256        BC923331E13DD49CE82EF4CA798A1F1145E8D8CCB463F03884F71DE352EFAD90
签名证书 SHA-256    53e7b4c9a76b4fa767c8d1596aadab54b3d5d276ecf2e14596b98d105c25a7e8
```

签名密钥位于本机 `keystore/`，**不要提交到仓库、不要打进源码包**。

## 功能范围

设置页从上到下为：**9键上滑/下滑 → 26键下滑 → 下滑标签 → 附加功能 → 备份与恢复**。

1. **9 键上滑/下滑**：`@#(1)`、`ABC(2)` … `WXYZ(9)` 九宫格及原供体空格键逐键配置。点击按键弹出与 26 键相同的对话框：下滑动作、自定义指令、标签文字/字号/偏移/颜色、上滑符号、上滑显示文案、符号字号/偏移/颜色。九键键码 `49..57`，首启默认 `4→全复制、5→全剪切、6→粘贴`；未配置上滑符号时保留宿主原生气泡，配置 `swipe_symbol_<49..57>` 后上滑提交该符号并替换键帽上方角标。
2. **26 键下滑**：A–Z（ASCII `65..90`）逐键配置动作/自定义指令、标签、上滑符号、字号、颜色和偏移；首启默认 `C→全复制、X→全剪切、V→粘贴`。
3. **下滑标签**：显示开关、标签颜色/字号/偏移、上滑符号颜色/字号；9 键与 26 键共用。
4. **附加功能**：下滑阈值、英文单字母模式、自动拆词上限、剪贴板数量上限/自动关闭/置顶、跨设备剪贴板写入历史、常用语自动关闭/置顶、横屏 9 键数字全宽。**已删除“自定义按键音效”开关及“按键音1-功能键 / 按键音2-普通键 / 按键音3-回车/确认 / 按键音4-删除键”四行**；`RuntimeBootstrap` 不再安装 `UserInteractiveManagerNext.c` 播放 Hook，旧配置 `custom_sound_enabled=true` 不再生效。
5. **备份与恢复**：设置页底部导出/导入 JSON，备份 9 键/26 键的下滑动作、自定义指令、标签及上滑符号配置；不包含外观特效、工具栏、AI 密钥或无关偏好。

已从设置界面移除：顶部声明文字、增强侧栏、触摸特效、立体效果、动态模糊、界面微调、颜色覆盖、调试菜单、自定义按键音效。底层运行时类仍保留在内嵌 dex 中以维持兼容，但不提供这些入口，也不注册对应 Hook。

动作表共 22 项：`none / copy / copyall / cut / cutall / paste / pasteall / movecursor / moveselect / selectbefore / selectafter / selectall / parastart / paraend / undo / redo / clipboard / commonphrase / imepicker / togglebar / openswipe / openapp`（`openswipe` 重定向到模块设置，`openapp` 启动该键配置的应用）。

自定义指令支持 `;;` 多指令，以及 `app:`、`key:`、`text:`、`hide`、`sh:`、`sh:su:`、`ai:`、裸 URI、`%s` 替换。

2.1.17 起：自定义指令 `app:<包名>` 与 `openapp` 共用同一套 `AppLauncher` 启动链，并读取同键的 `swipe_open_app_mode_<键码>` / `swipe_open_app_act_<键码>`（`handleSwipe` 传键码 → `executeCustomCommand(String,int)`）；未设置模式时按全屏处理。

2.1.18 起：裸 URI 自定义指令（如 `aitoolbar://scan`）也读取同键 `swipe_open_app_mode_<键码>`，经 `AppLauncher.launchUri(context, uri, modeSpec)` 走模块进程 `LaunchReceiver` / root shell / `ActivityOptions` 小窗链。

### 打开应用与小窗（2.1.9+）

每个按键的配置对话框新增「打开应用」区块：包名输入框、可搜索的应用选择器、小窗模式（不使用小窗 / 小窗模式）、测试启动按钮与悬浮窗授权入口。相关配置键：

| 键 | 说明 |
| --- | --- |
| `<键码>` | 动作，值为 `openapp` |
| `swipe_open_app_pkg_<键码>` | 目标应用包名 |
| `swipe_open_app_act_<键码>` | 启动 Activity（选择器写入，用于启动输入法不可见的应用） |
| `swipe_open_app_mode_<键码>` | `off` 全屏 / `auto` 按 ROM 自动取窗口模式 |

小窗实现：`ActivityOptions.makeBasic()` + `setLaunchBounds()` + 反射隐藏 API `setLaunchWindowingMode(int)`（先 `VMRuntime.setHiddenApiExemptions(["Landroid/app/"])`）；厂商窗口模式取值 ColorOS/realme/OnePlus/OPPO=100、HyperOS/OriginOS/AOSP=5、Flyme=11、MagicOS/EMUI=102。ColorOS 只接受 shell/root 身份的窗口模式，因此另有 `su -c "am start --windowingMode <mode> -n <component>"` 路径。

Android 11+ 包可见性：输入法进程看不到大部分应用，因此**应用列表**与**启动**都由模块自己的进程（`QUERY_ALL_PACKAGES`）完成，通过广播与输入法进程交换数据；启动应用需要给模块授予 `SYSTEM_ALERT_WINDOW`（后台启动豁免）。

## 架构

```text
官方豆包输入法 1.5.10 主进程
├─ LegacyEntry（LSPosed legacy 入口，作用域 com.bytedance.android.doubaoime）
│  └─ ImeApplication.onCreate 之后启动 RuntimeBootstrap
├─ RuntimeBootstrap
│  ├─ 提取内嵌 swipe.dex 到 code_cache（只读），CRC32+长度命名缓存；子 DexClassLoader 加载
│  ├─ DualClassLoader：swipe.* 来自内嵌运行时，宿主类来自官方 1.5.10
│  ├─ KeyboardView.drawText 两个重载：捕获键帽文字/矩形 → KeyMap + ThemeManager.sKeyRects；改写上滑符号角标
│  ├─ KeyboardView.onTouchEvent：下滑/上滑符号状态机，达阈值替换为 ACTION_CANCEL 取消宿主按键
│  ├─ 关于页注入“下滑手势”入口；由主进程已导出的 ImeZLinkDeepLinkActivity 承载设置页
│  ├─ 设置页：9键上滑/下滑、26键下滑、下滑标签、附加功能 + SettingsAugment 备份恢复卡片
│  └─ 不调用 LSHook.installAll；不安装自定义按键音 Hook
├─ swipe.dex（392,144 字节，286 个运行时类）
│  ├─ SwipeManager / FunctionManager / ThemeManager / CustomToolbar / AITask ...
│  └─ NativeManager 由模块的纯 Java 兼容层替代（不加载任何供体 .so）
└─ Bridge：NativeManager 状态/配置缓存、缓存反射与 Hook 兼容层
```

### 关键实现

- **原生桥替换**：供体 `NativeManager` 的 19 个 JNI 方法由 [NativeManager.java](app/src/main/java/swipe/NativeManager.java) 纯 Java 实现；当前键码、手势标志、配置缓存、颜色覆盖表由 [Bridge.java](app/src/main/java/work/doubao/gesture/runtime/Bridge.java) 持有。
- **键码捕获**：Hook `KeyboardView.drawText` 两个重载，记录每个键帽最新矩形并同步写入 `ThemeManager.sKeyRects`。26 键映射 ASCII `65..90`；9 键分组标签 `@#/ABC/…/WXYZ` 映射 `49..57`；数字板 `5/8/9/10` 不触发手势。
- **上滑符号外观与九键修复**：私有 `drawText` before 中识别键帽上方副符号，按 `swipe_symbol_display_<key>` → `swipe_symbol_<key>` 改写并应用字号/偏移/浅深色。主键文字统一用 `KeyMap.isMainCaption(kbdType, original)` 判断——九键键帽上方小数字角标（如 `2`）的 ASCII 恰好等于分组键码 `50`，但不能当主键文字跳过改写；`KeyMapTest` 已覆盖该规则。
- **九键入口**：`runtime-src/swipe/SwipeSettingsUI.smali` 的 `createSettingsUI` 调用 `create9KeySettings`，卡片标题为“9键上滑/下滑”；`tools/build-swipe-dex.py` 的 `UI_METHOD_NEW` 与 `NINE_KEY_TITLE_OLD/NEW` 保证从供体重建时保留入口。
- **删除自定义按键音效**：`SwipeSettingsUI.createExtraSettings` 中删除 `custom_sound_enabled` 开关与 4 次 `createSoundEditorRow`；`RuntimeBootstrap` 删除 `installCustomSoundHook()` 及 `mThemeGetInstance`/`mPlayCustomSound` 字段；`build-swipe-dex.py` 用 `SOUND_BLOCK_OLD` 精确删除该块并在找不到时报错。
- **手势消费**：`onTouchEvent` before 中维护状态机。向下或向上达到 `max(1, swipe_down_threshold) * density` 后把当前 MOVE 替换为合成 `ACTION_CANCEL` 交给宿主取消原生按键/气泡，后续 MOVE/UP 由模块消费；UP 时下滑调用 `SwipeManager.handleSwipe(1,x,y)` 执行动作，上滑符号通过 `Bridge.stopInputAndCommitPinyin()` + `Bridge.commitText(symbol)` 提交。多指与数字板不触发。
- **宿主字段迁移**：针对官方 1.5.10 重映射 `ImeService.F→O`、`InputView.c→d`、`InputViewRoot.r→s`、`IAppGlobals$a.y()→z()`。
- **资源 ID 迁移**：`build-swipe-dex.py` 比较供体与目标 `public.xml`，自动重映射 42 个资源 ID、91 处十六进制字面量。
- **进程隔离与设置入口**：`:Setting` 进程只注入“关于”页入口，不加载运行时；设置页由主进程已导出的 `ImeZLinkDeepLinkActivity` 承载，拦截其 `finish()` 并调用 `SwipeSettingsUI.createSettingsUI(activity)`。
- **运行时缓存**：内嵌 dex 按内容 CRC32 + 字节数命名缓存与优化目录，重建 dex 后自动使用新缓存。
- **Hook 策略**：不调用 `LSHook.installAll`；标签由 `drawText` after 调用缓存的 `ThemeManager.drawSwipeLabel`（`ThreadLocal` 防重入）；键盘类型缓存 150ms、DOWN 时强制刷新；键位矩形未变化不写表；未配置上滑符号时跳过副符号匹配；触摸特效/果冻仅在对应开关开启时进入原运行时（设置页已无这些入口）。
- **剪贴板**：`NativeManager` 的剪贴板能力通过反射调用官方 `KeyboardJni` 的 `getClipboardHistoryCount/getClipboardHistoryPage/insertClipboardHistory/deleteClipboardHistory/clearClipboardHistory`；`ClipboardHistory.e0.onClick` after 中当 `clipboard_auto_close=true` 且点击剪贴板提交分支时调用 `InputViewRoot.N0(false,0,false,new u2(root,false))` 隐藏剪贴板容器。
- **横屏 9 键数字全宽**：附加功能开关“横屏9键数字全宽（重启输入法生效）”，首次默认开启。Java 层 Hook `InputViewRoot.e0()` 对 `key_number` / `key_number_from26` 返回 false，关闭左侧 `Pinyin9SplitCandidateView` 大符号面板；核心 Hook 安装完成、`started=true` 之后才加载 `libdoubao_ime_patch.so`（arm64-v8a），按新版 `libkeyboard.so` 的 `NumberLayout::SetPos`、`IsLandscape26SplitEnabled` 指令特征打补丁。

## 安装与使用

1. 安装官方豆包输入法 `1.5.10`（versionCode `100510012`），并确保已安装、启用 LSPosed。
2. 安装 [DoubaoGestureLSP-2.1.8.apk](dist/DoubaoGestureLSP-2.1.8.apk)（同签名可覆盖安装旧版）。保持旧的 `com.doubaoime.patch` 横屏模块处于停用/卸载状态。
3. 在 LSPosed 管理器中启用“豆包下滑手势”，作用域只勾选 `com.bytedance.android.doubaoime`。
4. 强行停止豆包输入法后重新打开，切换一次输入法或重开键盘。
5. 点击模块图标“豆包下滑手势”→“打开下滑手势设置”；或在输入法里进入“关于输入法 → 下滑手势”。
6. 在“9键上滑/下滑”里点击九键任意键（`@#`、`ABC` … `WXYZ`，含空格）配置下滑动作、自定义指令、标签与上滑符号；在“26 键下滑”里配置字母键；在“下滑标签”中打开“显示下滑功能标签”。
7. 九键上滑：未配置上滑符号的键保持宿主原生气泡；配置 `swipe_symbol_<键码>`（或上滑显示文案）后，上滑过阈值并松手提交该符号，键帽上方角标同步显示。
8. 需要迁移配置时，在页面底部“备份与恢复”点“备份配置”保存 JSON；换机或重置后点“恢复配置”选择该 JSON。

设置页“附加功能”中的“横屏9键数字全宽”修改后需要重启输入法。日志标签：`DoubaoGesture`（模块引导/键位/Hook 计数）、`LSHook`（供体运行时）、`DoubaoImePatch`（native 补丁）、`AndroidRuntime`（崩溃栈）。若升级后无法启动，先在 LSPosed 中停用模块并重启输入法。

## 构建与测试

本机已验证环境：JDK `D:\Android\Android Studio\jbr`（JDK 25）、Gradle 9.3.0（`D:\tools\gradle\gradle-9.3.0`）、Android SDK 37 / Build-Tools 37.0.0。

> **路径注意**：AGP 默认拒绝含中文的项目路径，且 Robolectric 在中文路径下无法执行测试。本机桌面源码目录含中文，因此请同步到纯 ASCII 工作目录（如 `D:\DSH-gongzuo\DoubaoGestureLSP`）后构建；`gradle.properties` 的 `android.overridePathCheck=true` 仅让 AGP 放行，测试与发布仍建议在 ASCII 路径执行。`tools/sign-release.ps1` 从中文路径运行时会自动完成镜像、构建、签名并把 `DoubaoGestureLSP-<version>*` 复制回 `dist/`。

```powershell
# 手动镜像到 ASCII 工作目录
robocopy "C:\Users\Administrator\Desktop\豆包下滑LSP源码\DoubaoGestureLSP" `
  D:\DSH-gongzuo\DoubaoGestureLSP /MIR /XD build .gradle dist

# 或直接运行发布脚本（自动测试 + assembleRelease + zipalign + 签名 + 验签）
powershell -NoProfile -ExecutionPolicy Bypass `
  -File .\tools\sign-release.ps1
```

签名密钥位于 `keystore/`（`doubao-gesture-release.jks`、`keystore.properties`），后续同签名升级必须使用同一密钥。首次在无密钥的环境运行脚本会自动生成新密钥，自签名 APK 不能覆盖安装维护者签名的 APK。

重新生成内嵌运行时（可选）：

```powershell
# 直接汇编当前 runtime-src（smali 3.0.10），产物应与 app/src/main/resources/swipe.dex 一致
java -cp "<smali-runner>\libs\*" com.android.tools.smali.smali.Main assemble `
  runtime-src -o app\src\main\resources\swipe.dex

# 从供体 1.5.6 原始 smali 全量重建（自动应用宿主适配、资源映射、九键恢复、音效删除、横屏开关）
python tools\build-swipe-dex.py `
  --smali-dir <供体解包>\smali_classes4\swipe `
  --target-public <官方 1.5.10 解包>\res\values\public.xml `
  --smali-runner D:\DSH-gongzuo\work\smali-runner `
  --java 'D:\Android\Android Studio\jbr\bin\java.exe' `
  --out app\src\main\resources\swipe.dex `
  --stage runtime-src
```

### 已执行的验证

- **单元测试 18/18 通过**：`BridgeTest` 8 项、`KeyMapTest` 7 项（含九键分组→键码映射、九键数字角标非主键帽判定、九键角标归属键定位）、`SettingsAugmentTest` 2 项、`SettingsActivityTest` 1 项。
- **发布产物**：`versionCode=20018`、`versionName=2.1.8`，通过 `apksigner verify`（v2/v3，证书 SHA-256 `53e7b4c9…a7e8`）与 `zipalign -c -v 4`。
- **内嵌 dex**：392,144 字节，SHA-256 `0FB7BFA4259E5CDB45752CBB3A83F264269689DA2612DFEBF7D2D5A510582084`；APK 内 `swipe.dex` 哈希与源文件一致；286 个运行时类，91 处资源字面量重映射。
- **结构核对**：`doHook` 指向 `Bridge.install`，旧宿主字段无残留，`NativeManager` 已移除；`createSettingsUI` 调用 `create9KeySettings` 且九键卡片标题为“9键上滑/下滑”；`createExtraSettings` 不再含 `custom_sound_enabled`、`createSoundEditorRow` 或按键音行；`RuntimeBootstrap` 不再含 `installCustomSoundHook`/`custom_sound_enabled`/`mPlayCustomSound`。
- **重建一致性**：用供体 1.5.6 原始 smali 运行更新后的 `build-swipe-dex.py`，产物与交付 `swipe.dex` 哈希完全一致。
- **包内容**：APK 含 `assets/xposed_init`、`swipe.dex`、`libdoubao_ime_patch.so`、`LegacyEntry`/`Bridge`/`NativeManager` 类，不含编译期 Xposed 桩。
- **锚点体检**：`check-target-anchors.py` 对官方 1.5.10 解包目录与 `libkeyboard.so` 的 24 项检查全部通过（Java 方法/字段、Manifest、资源 ID、native 导出与指令特征）。

### 尚未验证的部分

本机没有可用的 Android 设备（模拟器因 Windows 虚拟化未启用且仅有 Play Store 镜像而无法启动），因此**尚未在真机上完成 ART Hook、真实输入法进程触摸、绘制与设置的端到端验收**；上述结果属于 JVM/Robolectric 单元测试、静态反汇编与构建/签名验证。

真机验收建议：

1. 打开模块设置，确认从上到下显示“9键上滑/下滑 / 26 键下滑 / 下滑标签 / 附加功能 / 备份与恢复”，顶部无声明文字、第一项可点击。
2. 展开“9键上滑/下滑”，确认 3×3 九宫格（`@#`、`ABC`…`WXYZ`）与底部空格键正常渲染；点击 `ABC` 弹出配置框，确认下滑动作、自定义指令、标签、上滑符号等字段齐全。
3. 切到九键拼音：给 `ABC`(50) 配置“粘贴”等下滑动作并开启标签，确认键帽显示标签、下滑松手只执行一次且不额外输入 `2`/字母；验证默认 `4/5/6 → 全复制/全剪切/粘贴`。
4. 给九键某键配置上滑符号（如 `ABC` → `！`），确认键帽上方角标显示为 `！`（或上滑显示文案），上滑松手只提交一次符号、不触发宿主原生气泡或字母候选；未配置上滑符号的九键键仍保持原生气泡。
5. 普通点按、长按、上滑符号与 26 键原生输入保持正常；快速连打检查延迟。
6. 给 C 配置“全复制”并打开标签：确认 C 键显示标签，下滑松手只执行一次，不额外输入 c。
7. 验证滑移/滑选、剪贴板/常用语、撤销/重做与自定义指令。
8. 配置若干按键动作与上滑符号后备份为 JSON；修改或清空配置再恢复，确认动作、标签、符号和颜色恢复。
9. 展开“附加功能”滚到底，确认**不再出现**“自定义按键音效”开关及“按键音1-功能键 / 按键音2-普通键 / 按键音3-回车/确认 / 按键音4-删除键”四行，“常用语点击置顶”下方直接是横屏 9 键开关；旧配置 `custom_sound_enabled=true` 时按普通键、功能键、回车、删除，确认不再播放自定义按键音。
10. 逐项检查标签颜色/字号/偏移；若某项异常，记录 `DoubaoGesture` 与 `LSHook` 日志。
11. 模糊、主键盘 3D、原生键盘换肤、AI 语音润色属于高侵入/原生依赖项，作为第二批真机回归项。

## 已知边界

- 目标锁定官方 `1.5.10 / 100510012`。豆包后续版本若再次改混淆名、资源 ID 或绘制路径，需要更新适配表后重新生成 `swipe.dex`（流程见 [docs/MAINTENANCE-2.1.8.md](docs/MAINTENANCE-2.1.8.md)）。
- 供体 `libdbi.so` 的原生能力（原生按键矩形、原生颜色注入、私有剪贴板搜索扩展、用户词库 JNI、原生翻译框写入等）没有随模块分发。键位矩形由 `drawText` 重建；剪贴板基础读写已接到官方 `KeyboardJni`；Web 管理端的用户词库导入导出、全文剪贴板搜索、原生换肤等仍为降级/只读空结果。
- 设置页只显示保留的 4 类功能与备份卡片；果冻、主键盘 3D、原生换肤、真系统模糊、面板协调等深度宿主效果未启用。
- 九键上滑符号沿用 Java 绘制路径：改写九键键帽上方的小数字角标（`ficon_text`）。若宿主后续版本改为原生绘制角标或不再走 `KeyboardView.drawText`，手势提交仍可用，但角标外观可能不会同步变化，需要重新适配。
- 九键卡片中的“空格(48)”为原供体设置项；主线键位捕获只识别 `@#`/`ABC`…`WXYZ` 分组主键帽，空格手势未纳入捕获，配置后可能不生效。
- 自定义按键音效已从设置页删除且不再安装播放 Hook；`swipe.dex` 中供体的 `createSoundEditorRow`、`showSoundEditorDialog`、`ThemeManager.playCustomKeySound` 等类/方法作为未调用代码保留，不影响界面与播放。SharedPreferences 中可能残留的 `custom_sound_enabled`、`sound_*` 旧偏好不会被读取或执行。
- `ai:` 显式命令与 AI 设置使用原版 HTTP 实现，会把选中文字/全文及 API Key 发送到用户配置的接口；API Key 在目标应用私有 `swipe_preferences` 中明文保存。
- 自定义 `sh:`/`sh:su:` 指令为原版能力，拥有输入法进程 UID 权限；仅从可信来源导入配置。

## 维护入口

- 2.1.22 维护手册（检测更新 HTTP 403 修复）：[docs/MAINTENANCE-2.1.22.md](docs/MAINTENANCE-2.1.22.md)
- 2.1.21 维护手册（检测更新卡片改版）：[docs/MAINTENANCE-2.1.21.md](docs/MAINTENANCE-2.1.21.md)
- 2.1.20 维护手册（检测更新）：[docs/MAINTENANCE-2.1.20.md](docs/MAINTENANCE-2.1.20.md)
- 2.1.19 维护手册（应用选择器「本进程受限」提示标红）：[docs/MAINTENANCE-2.1.19.md](docs/MAINTENANCE-2.1.19.md)
- 2.1.18 维护手册（裸 URI 自定义指令小窗适配）：[docs/MAINTENANCE-2.1.18.md](docs/MAINTENANCE-2.1.18.md)
- 2.1.17 维护手册（自定义指令 app: 小窗适配、说明文字标红）：[docs/MAINTENANCE-2.1.17.md](docs/MAINTENANCE-2.1.17.md)
- 2.1.16 维护手册（一页速查、打开应用/小窗、失效速查）：[docs/MAINTENANCE-2.1.16.md](docs/MAINTENANCE-2.1.16.md)
- 2.1.8 基础维护手册（代码地图、升级适配流程、安全清单）：[docs/MAINTENANCE-2.1.8.md](docs/MAINTENANCE-2.1.8.md)
- 2.1.22 变更记录：[docs/CHANGELOG-2.1.22.md](docs/CHANGELOG-2.1.22.md)；2.1.9–2.1.22 各版：[docs/](docs/)
- 备份：上级目录 `backups/` 现有 2.1.8、2.1.16、2.1.17、2.1.18、2.1.19、2.1.20、2.1.21 与 2.1.22 八套（APK、干净源码包、CHANGELOG、MAINTENANCE）与 `SHA256SUMS.txt`。
- 一键重建：`tools\rebuild.ps1`（先 `build-dex.ps1` 再 `sign-release.ps1`）。
