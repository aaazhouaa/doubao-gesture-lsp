# 豆包下滑手势 2.1.8 维护手册

> 当前版本：`2.1.8` / `versionCode 20018`，包名 `work.doubao.gesture`。  
> 目标：官方豆包输入法 `1.5.10`（`com.bytedance.android.doubaoime` / `100510012` / `arm64-v8a`）。  
> 功能供体：修改版 `1.5.6` 的 `swipe` 包，只用于提取并适配 smali；模块不加载供体的 `libdbi.so` / `liblsplant.so`。  
> 验证状态：JVM/Robolectric 单元测试 18/18、release 构建、签名、zipalign、dex 反汇编、供体重建一致性、锚点体检 24/24 均通过；**尚无真机端到端验收**（本机没有 Android 设备）。

## 1. 当前产物与校验

| 路径 | 说明 |
| --- | --- |
| `dist/DoubaoGestureLSP-2.1.8.apk` | 已签名发布 APK（同签名可覆盖旧版） |
| `dist/DoubaoGestureLSP-2.1.8-source.zip` | 干净源码包：不含签名密钥、本机配置、日志、构建缓存 |
| `app/src/main/java/work/doubao/gesture/` | 模块入口、运行时 Hook、键位、设置增强 |
| `app/src/main/java/swipe/NativeManager.java` | 供体 `NativeManager` 的纯 Java 替代层 |
| `app/src/main/resources/swipe.dex` | 内嵌运行时：392,144 字节，286 个类 |
| `runtime-src/swipe/` | 可审阅、可直接汇编的适配后 smali |
| `tools/build-swipe-dex.py` | 从供体原始 smali 重建 `swipe.dex`（含 2.1.8 的界面定制） |
| `tools/check-target-anchors.py` | 输入法升级后的静态锚点体检 |
| `tools/sign-release.ps1` | 测试、release 构建、zipalign、apksigner、验签 |
| `docs/CHANGELOG-2.1.8.md` | 本版变更记录（含九键恢复、九键上滑符号修复、删除自定义按键音效） |

```text
APK SHA-256       94159438BB2718AA19D87572EBD1B8750AF58824508A98C11D12A02F9D6FC608
swipe.dex SHA-256 0FB7BFA4259E5CDB45752CBB3A83F264269689DA2612DFEBF7D2D5A510582084
签名证书 SHA-256   53e7b4c9a76b4fa767c8d1596aadab54b3d5d276ecf2e14596b98d105c25a7e8
```

签名密钥在项目 `keystore/`（`doubao-gesture-release.jks` + `keystore.properties`），**绝不提交、绝不打进源码包**。

## 2. 当前功能与设置页

设置页从上到下固定为：**9键上滑/下滑 → 26键下滑 → 下滑标签 → 附加功能 → 备份与恢复**。

- **9 键上滑/下滑**（kbdType=1）：`@#`、`ABC`…`WXYZ` 九宫格 + 原供体空格键。键码 `49..57`；首次初始化默认 `4→全复制(copyall)`、`5→全剪切(cutall)`、`6→粘贴(paste)`。上滑未配置符号时保留宿主原生气泡；配置 `swipe_symbol_<49..57>` 后上滑提交该符号并替换键帽上方角标。
- **26 键下滑**（kbdType 0/2/7/11）：键码 `65..90`，默认 `C→全复制`、`X→全剪切`、`V→粘贴`。
- **下滑标签**：`show_swipe_label`、标签颜色/字号/偏移、上滑符号颜色/字号；`ThemeManager.getSwipeLabelForKeyText` 原生支持 kbdType=1。
- **附加功能**：下滑阈值、英文单字母模式、自动拆词上限、剪贴板数量上限/自动关闭/置顶、跨设备剪贴板写入历史、常用语自动关闭/置顶、横屏 9 键数字全宽。**自定义按键音效已删除**：界面不再有开关与 4 行编辑项，`RuntimeBootstrap` 不再安装 `UserInteractiveManagerNext.c` Hook，旧配置 `custom_sound_enabled=true` 无效。
- **备份与恢复**：`SettingsAugment.isSwipeKey` 过滤保存/恢复的配置；JSON 格式 `doubao-swipe-backup` v1。

配置存在目标应用私有 `SharedPreferences("swipe_preferences")`，全字符串；缺失或 `"none"` 视为未配置。`SwipeManager.saveSwipeConfig → updateCache → NativeManager.setConfigCache → Bridge.putConfig` 热更新。

## 3. 代码地图与关键实现

### 3.1 启动与进程隔离

- `LegacyEntry` 是 LSPosed legacy 入口，Hook `ImeApplication.onCreate` 后调用 `RuntimeBootstrap.start(loader, context)`。
- `RuntimeBootstrap.start` 先用 `isMainProcess` 判断：`:Setting` 等次进程只注入“关于”页入口，**不加载** `swipe.dex`、不安装键盘 Hook；主进程才加载运行时。
- `extractRuntimeDex` 把资源 `swipe.dex` 解到 `code_cache`，按 **CRC32 + 字节数**命名缓存与优化目录，重建 dex 后自动换新缓存。
- 设置页由主进程已导出的 `ImeZLinkDeepLinkActivity` 承载：拦截其 `finish()`，在 `onCreate` after 调 `SwipeSettingsUI.createSettingsUI(activity)`；`onDestroy` 清静态引用。

### 3.2 Hook 安装顺序（主进程）

1. `resolveRuntime()`：解析 `swipe.*` 与宿主类、缓存反射方法、调用 `SwipeManager.loadConfigToMemory()`。
2. `installDrawCapture()`：Hook `KeyboardView.drawText` 两个重载。
3. `installTouchHook()`：Hook `KeyboardView.onTouchEvent(MotionEvent)` before。
4. `installSidebarHooks()`：`InputViewRoot` 构造器 after 与 `e(KeyboardView,KeyboardView)` after。
5. `installClipboardAutoCloseHook()`：`ClipboardHistory.e0.onClick` after。
6. `installLandscapeNumericJavaHook()`：`InputViewRoot.e0()Z` after（`landscape_numeric_fullwidth` 开启时）。
7. `installSettingsHooks()`、`installAboutEntry()`、`installOpenSettingsRedirect()`。
8. `started = true` 后才 `loadLandscapeNative()`（native 补丁最后加载）。

### 3.3 键位捕获与上滑符号

- `drawText` 两个重载：
  - public `(String, Typeface, int, int, int, boolean, float, float, Rect, boolean)`，Rect 下标 **8**；
  - private `(String, Typeface, int, int, boolean, float, float, Rect, boolean)`，Rect 下标 **7**。
- `KeyMap.isSupportedBoard(kbdType)`：`0/1/2/7/11`；数字板 `5/8/9/10` 不触发手势。
- `KeyMap.isMainCaption`：26 键为单个 `a-z` 字母；9 键为 `@#`/`ABC`/`DEF`/`GHI`/`JKL`/`MNO`/`PQRS`/`TUV`/`WXYZ` 分组文案，映射键码 `49..57`。
- **九键上滑符号判定**：九键键帽上方小数字角标（`ficon_text="2"` 等）的 ASCII 与分组键码同为 50，旧 `keycodeForText(original)==owner` 会误判为主键。`replaceSwipeSymbol` 现统一用 `KeyMap.isMainCaption(kbdType, original)` 判断主键文字；角标进入 `swipe_symbol_display_<key>` → `swipe_symbol_<key>` 改写并应用字号/偏移/颜色。修改这里时同时检查 `KeyMapTest.nineKeyDigitBadgeIsSecondaryWhileLetterGroupIsPrimary`。
- 主键矩形由 `KeyMap.record` 记录并写入 `ThemeManager.sKeyRects`；未变化不重复写表。`DRAWING_LABEL` ThreadLocal 防止标签绘制递归。

### 3.4 触摸状态机

- DOWN：重置状态，`Bridge.refreshKbdType()` 强制刷新键盘类型，`KeyMap.lookup` 取键码，写 `Bridge.setCurrentKeycode`，调用 `handleSwipe(0,x,y)`。
- MOVE：未消费且单指、非数字板时，`dy > 0 && dy >= threshold`（`threshold = max(1, swipe_down_threshold) * density`）→ 消费并 `handleSwipe(2,…)`；`dy < 0 && -dy >= threshold` 且 `swipe_symbol_<code>` 已配置 → 记录符号并消费。消费时把当前 MOVE 换成合成 `ACTION_CANCEL` 交给宿主取消原生按键/气泡。
- UP：已消费时，下滑调 `handleSwipe(1,x,y)` 执行动作；上滑符号走 `Bridge.stopInputAndCommitPinyin()` + `Bridge.commitText(symbol)`；返回 `true` 消费事件。多指 `ACTION_POINTER_DOWN` 后不再武装，已消费则消费后续事件。
- 数字板 `5/8/9/10` 不触发；kbdType 1（九键）与 26 键共用同一状态机。

### 3.5 内嵌运行时（`swipe.dex`）的定制

`runtime-src/swipe` 已包含全部定制，直接汇编与 `app/src/main/resources/swipe.dex` 字节一致。`tools/build-swipe-dex.py` 从供体原始 smali 重建时会自动应用：

| 常量/逻辑 | 作用 |
| --- | --- |
| `REPLACEMENTS` | 宿主字段迁移：`ImeService.F→O`、`InputView.c→d`、`InputViewRoot.r→s`、`IAppGlobals$a.y()→z()` |
| 资源 ID 自动重映射 | 按供体与目标 `public.xml` 的 `(type,name)` 比较，91 处字面量自动替换 |
| `UI_METHOD_NEW` | 重写 `SwipeSettingsUI.createSettingsUI`：调用 `create9KeySettings`、`create26KeySettings`、`createSwipeLabelSettings`、`createExtraSettings`、`SettingsAugment.addBackupSection` |
| `NINE_KEY_TITLE_OLD/NEW` | 九键卡片标题 `9键下滑` → `9键上滑/下滑`；找不到直接报错 |
| `SOUND_BLOCK_OLD` | 从 `createExtraSettings` 精确删除 `custom_sound_enabled` 开关与 4 次 `createSoundEditorRow`；找不到直接报错 |
| `EXTRA_INJECT` | 在 `createExtraSettings` 末尾注入 `landscape_numeric_fullwidth` 开关（“横屏9键数字全宽（重启输入法生效）”） |
| `HOOK_OLD/HOOK_NEW` | 替换 `LSHook` 的 native `doHook` 为 `Bridge.install`；不安装原版 Hook 图 |

供体里 `createSoundEditorRow`、`showSoundEditorDialog`、`ThemeManager.playCustomKeySound` 等类/方法仍在 dex 中作为未调用代码保留，不影响界面与播放。

### 3.6 其他已启用能力

- **横屏 9 键数字全宽**：Java 层 Hook `InputViewRoot.e0()` 对 `key_number`/`key_number_from26` 返回 false，关闭左侧分屏符号面板；native 补丁（`libdoubao_ime_patch.so`，arm64-v8a）在 `started=true` 后按多路径探测加载，按 `libkeyboard.so` 的 `NumberLayout::SetPos`、`IsLandscape26SplitEnabled` 特征打补丁。
- **剪贴板自动关闭**：`ClipboardHistory.e0.onClick` after，仅 `clipboard_auto_close=true` 且 `a==0` 时调用 `InputViewRoot.N0(false,0,false,new u2(root,false))`。
- **标签绘制**：public `drawText` after 中当 `show_swipe_label=true` 时调用 `ThemeManager.drawSwipeLabel`。
- **未启用/已移除**：`LSHook.installAll`、自定义按键音 Hook、侧栏/触摸特效/果冻/模糊等深度效果的 UI 入口（底层类保留，默认不进入）。

## 4. 下次更新 / 适配流程

1. **保留旧环境**：不要覆盖现有 1.5.10 解包目录与可用产物；新版解包到新目录。
2. **解包新版**：`apktool d <apk> -o work\new-apktool -f`，必要时 `jadx -d work\new-jadx <apk>`。
3. **锚点体检**：
   ```powershell
   $env:PYTHONPATH = '<lief 所在目录>'
   python tools\check-target-anchors.py `
     --apktool-dir work\new-apktool `
     --libkeyboard work\new-apktool\lib\arm64-v8a\libkeyboard.so
   ```
   当前 1.5.10 期望 `OK=24 MISSING=0 MISMATCH=0 WARN=0 ERROR=0`。出现 MISSING/MISMATCH 先按第 6 节重定位。
4. **更新运行时适配**：把新版 `res\values\public.xml` 传给 `build-swipe-dex.py --target-public`；若宿主字段改名，改 `REPLACEMENTS`；若设置页 smali 的 `.line`/顺序变化导致 `SOUND_BLOCK_OLD`、`EXTRA_METHOD_RE` 等匹配失败，按新版 smali 更新脚本常量（脚本会显式报错，不会静默产出坏 dex）。
5. **更新 Java 锚点**：`RuntimeBootstrap` 中 `drawText`/`onTouchEvent`/`InputViewRoot.e0/G/N0`/`ClipboardHistory.e0` 等签名变化时同步修改。native 特征变化时重做 `libdoubao_ime_patch.so` 补丁。
6. **递增版本**：`app/build.gradle` 的 `versionCode`/`versionName` 与 `tools/sign-release.ps1` 的 `$version` 保持一致。
7. **构建与签名**：
   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File tools\sign-release.ps1
   ```
   脚本会运行单测与 `assembleRelease`，再 zipalign、apksigner 签名、验签并输出到 `dist/`。本机源码在中文桌面路径时脚本会自动镜像到 `D:\DSH-gongzuo\DoubaoGestureLSP`（ASCII）构建，再把 `DoubaoGestureLSP-<version>*` 复制回当前 `dist/`。也可按 README 手动 robocopy 后在 ASCII 路径运行 Gradle。
8. **验证**：单测、`apksigner verify`、`zipalign -c`；对新旧 `swipe.dex` 做 baksmali 对比确认只有预期类变化；可选地跑一遍供体重建并对比 SHA-256。
9. **更新文档与备份**：更新 `README.md`、`docs/CHANGELOG-<version>.md`、本手册的版本/哈希；把 APK、干净源码包、CHANGELOG 复制到 `backups/`，更新 `backups/SHA256SUMS.txt`。
10. **发布**：推送 GitHub main、创建新 tag/release、上传 APK 与干净源码包，核对 GitHub asset `digest` 与本地 SHA-256，并在 release notes 写明校验值。
11. **真机验收**：见 README 验收清单；本机无设备，真机项需单独确认后再宣布已验证。

### 4.1 重新生成 `swipe.dex`

```powershell
# 直接汇编当前 runtime-src（smali 3.0.10）
java -cp "<smali-runner>\libs\*" com.android.tools.smali.smali.Main assemble `
  runtime-src -o app\src\main\resources\swipe.dex

# 从供体 1.5.6 原始 smali 全量重建（会同时应用 REPLACEMENTS、资源映射、九键恢复、音效删除、横屏开关注入）
python tools\build-swipe-dex.py `
  --smali-dir <供体解包>\smali_classes4\swipe `
  --target-public <官方 1.5.10 解包>\res\values\public.xml `
  --smali-runner D:\DSH-gongzuo\work\smali-runner `
  --java 'D:\Android\Android Studio\jbr\bin\java.exe' `
  --out app\src\main\resources\swipe.dex `
  --stage runtime-src
```

> 直接汇编 `runtime-src` 的产物应与供体重建产物哈希一致（当前为 `0FB7BFA4…1082084`）。若不一致，说明 `runtime-src` 与 `build-swipe-dex.py` 的定制不同步，先修脚本或重新生成 `runtime-src`。

## 5. 源码包与发布安全清单（每次发布必做）

**源码包 / GitHub 仓库绝不允许包含：**

```text
keystore/  *.jks  *.keystore  keystore.properties
local.properties  *.log  .gh_token
build/  build-stub/  .gradle/  dist/  backups/  __pycache__/  .idea/
```

- 本机干净打包示例（先 `robocopy` 到临时 stage 再 `Compress-Archive`）：
  ```powershell
  robocopy . <stage>\DoubaoGestureLSP /E `
    /XD build .gradle dist backups keystore __pycache__ build-stub .idea `
    /XF local.properties *.log *.jks *.keystore keystore.properties
  ```
- 打包后必须扫描 zip 条目确认无上述敏感项，并计算 SHA-256。
- 替换源码包后，同步更新：`dist/`、`backups/`、`backups/SHA256SUMS.txt`、GitHub Release notes 中的源码包 SHA-256；APK 未变时不要改 APK 哈希。
- 发布前检查 GitHub 仓库树同样不含敏感路径；token 只经环境变量/临时文件使用，用完删除。
- **签名密钥若曾公开**：必须视为已泄露。生成新 keystore、递增 `versionCode/versionName` 重新签名发布，并公告需要卸载旧版再安装新签名版本；不要继续用旧密钥发布。

## 6. 失效速查

| 现象 | 优先检查 |
| --- | --- |
| 模块完全不生效、关于页无入口 | LSPosed 启用/作用域；包名与签名；`assets/xposed_init`；`LegacyEntry` 是否加载；是否同时启用了旧 `com.doubaoime.patch` |
| 下滑/标签全失效但模块启动页能开 | `RuntimeBootstrap.start` 是否 `started=true`；内嵌 dex 是否按新哈希缓存加载；`KeyboardView.drawText/onTouchEvent` 签名；`KeyMap` 是否收到主键帽 |
| 九键卡片不显示 | 内嵌 `swipe.dex` 是否为 2.1.8（SHA-256 `0FB7…`）；`createSettingsUI` 是否调用 `create9KeySettings`；`build-swipe-dex.py` 的 `UI_METHOD_NEW` 是否被改坏 |
| 九键下滑能触发但键位错/无标签 | `KeyMap.isMainCaption` 对 kbdType=1 的分组文案；`lookup` 键码 `49..57`；`ThemeManager.drawSwipeLabel` / `sKeyRects` |
| 九键上滑符号不显示/不改写 | `replaceSwipeSymbol` 是否仍用 `KeyMap.isMainCaption(kbdType, original)`；`swipe_symbol_<key>` 是否进入 `Bridge.CONFIG`；宿主 `ficon_text` 绘制路径是否仍走 private `drawText` |
| 设置页仍有“自定义按键音效” | 是否仍加载旧 `swipe.dex` 缓存；`SwipeSettingsUI.createExtraSettings` 是否还含 `custom_sound_enabled`/`createSoundEditorRow`；`RuntimeBootstrap` 是否还有 `installCustomSoundHook` |
| 设置页打不开/闪退 | 承载 Activity 是否仍导出且在主进程；`Activity.finish` 拦截；`:Setting` 进程是否误加载重运行时 |
| 横屏左侧面板还在 / 数字仍半宽 | `InputViewRoot.e0()/G()` 是否仍存在；`libdoubao_ime_patch.so` 是否加载成功（日志 `landscape native loaded`）；`libkeyboard.so` 导出符号与指令特征是否变化 |
| 剪贴板自动关闭失效 | `ClipboardHistory.e0`、字段 `a`、`InputViewRoot.N0`、`u2` 构造器、`clipboard_auto_close` 配置 |
| 新版整体失效 | 先停用模块并重启输入法；再按第 4 节从锚点体检开始重适配 |

日志标签：`DoubaoGesture`（模块引导/键位/Hook 计数）、`LSHook`（供体运行时）、`DoubaoImePatch`（native 补丁）、`AndroidRuntime`（崩溃栈）。

## 7. 不要做的事

- 不要把实验性混合触摸闸门合并进当前稳定主线。
- 不要在 `:Setting` 进程加载 `swipe.dex` 或 native。
- 不要在核心 Hook 安装完成、`started=true` 之前加载 native。
- 不要调用 `LSHook.installAll` 或恢复自定义按键音 Hook。
- 不要同时启用旧的 `com.doubaoime.patch` 横屏模块。
- 不要更换 `applicationId`；除计划中的密钥轮换外，不要更换签名密钥。
- 不要把 `keystore/`、`local.properties`、`dist/`、`backups/`、日志、构建缓存打进源码包或提交到 GitHub。
- 不要把本机特定路径（`D:\DSH-gongzuo\...`、`D:\tools\...`）硬编码到新的通用脚本里；它们是当前构建机的已验证路径，换机时按 README 调整。
