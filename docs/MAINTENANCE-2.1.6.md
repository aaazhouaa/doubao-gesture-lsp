# 豆包下滑手势 2.1.6 维护与新版适配手册

> 基线：官方豆包输入法 `com.bytedance.android.doubaoime` **1.5.10 / versionCode 100510012 / arm64-v8a**。  
> 功能供体：修改版豆包输入法 `1.5.6 / 100506010` 中的 `swipe` 包。  
> 2.1.6 已真机确认：下滑/标签/上滑符号/备份正常，横屏 9 键数字全宽与去顶部符号栏正常。  
> **主线基于 2.1.2 稳定触摸实现；2.2.0 的混合触摸闸门不在主线，不要混入发布包。**

## 1. 项目结构与交付物

| 路径 | 作用 |
| --- | --- |
| `app/src/main/java/work/doubao/gesture/LegacyEntry.java` | legacy Xposed 入口，Hook `ImeApplication.onCreate` |
| `app/src/main/java/work/doubao/gesture/runtime/RuntimeBootstrap.java` | 主进程运行时、全部宿主 Hook、native 加载、设置页承载 |
| `.../runtime/Bridge.java` | `NativeManager` 状态、配置缓存、反射缓存、符号配置标记 |
| `.../runtime/KeyMap.java` | 从 `drawText` 动态收集键位矩形，键码换算 |
| `.../runtime/SettingsAugment.java` | 备份/恢复卡片、设置页顶部安全间距 |
| `.../runtime/SettingsActivity.java` | 模块自身启动页，只负责说明与跳转 |
| `app/src/main/java/swipe/NativeManager.java` | 供体 `NativeManager` 的纯 Java 替代，不依赖 `libdbi.so` |
| `app/src/main/resources/swipe.dex` | 适配后的供体运行时（286 个类） |
| `app/src/main/jniLibs/arm64-v8a/libdoubao_ime_patch.so` | 横屏数字全宽 native 补丁库（旧模块库重定位特征后的版本） |
| `runtime-src/swipe/` | 可审阅的适配后 smali |
| `tools/build-swipe-dex.py` | 从供体 smali 重建 `swipe.dex` 的脚本 |
| `tools/sign-release.ps1` | 测试、release 构建、zipalign、apksigner、验签 |
| `tools/check-target-anchors.py` | 下次升级输入法后，静态核对所有兼容锚点 |
| `keystore/` | 发布签名私钥与密码配置，必须离线备份 |

发布签名证书 SHA-256：

```text
53e7b4c9a76b4fa767c8d1596aadab54b3d5d276ecf2e14596b98d105c25a7e8
```

2.1.6 APK SHA-256：

```text
34C39997ADF6653BB615AEE67600272072DC9A027C00257D8DA28B0F4A9A4EC1
```

## 2. 版本演进中踩过的坑（不要回退）

1. **设置页进程**：官方 `SettingsActivityNext` 在 `:Setting`。该进程只能做轻量注入（关于入口），不能加载键盘运行时或安装触摸/绘制 Hook，否则闪退。设置页改由主进程已导出的 `ImeZLinkDeepLinkActivity` 承载。
2. **内嵌 dex 缓存**：旧实现固定缓存名 `doubao_gesture_runtime_20000.dex`，升级模块仍执行第一次安装的旧 dex，导致界面裁剪不生效。现按 `CRC32 + 字节数` 生成文件名与优化目录。
3. **性能**：不要调用供体 `LSHook.installAll`。主进程只保留模块自己的少量 Hook；标签、键位、上滑符号、剪贴板关闭、横屏数字均为直接实现。禁用状态下不进入触摸特效/果冻/按键音。
4. **2.1.4 native 事故**：native 库在启动早期加载且路径探测不完整，出现下滑全失效、关于入口消失。2.1.5 去掉 native 后真机稳定；2.1.6 在所有核心 Hook 安装完、`started=true` 之后才加载 native，并补齐旧模块验证过的全部路径探测。
5. **独立旧横屏模块冲突**：`com.doubaoime.patch` 不要与 `work.doubao.gesture` 同时启用；旧独立修复包已撤回。

## 3. 核心手势与绘制修改点

### 3.1 配置与状态

- 配置仍存目标输入法私有 `SharedPreferences("swipe_preferences")`，全字符串；缺失/`"none"` 视为未配置。
- `SwipeManager.saveSwipeConfig` → `NativeManager.setConfigCache` → `Bridge.putConfig`，因此 `Bridge.getConfig()` 始终与设置同步。
- `NativeManager` 的 19 个原 JNI 方法全部纯 Java 实现：键码/手势标志/配置缓存/颜色表/翻译框文本/剪贴板包装；用户词库等私有 native 能力降级。
- 默认键位仍由供体 `SwipeManager.loadConfigToMemory()` 首次初始化：26 键 `C→copyall, X→cutall, V→paste`。

### 3.2 键位捕获

- Hook `KeyboardView.drawText` 两个重载：
  - public `(String, Typeface, int, int, int, boolean, float, float, Rect, boolean)`，Rect 在参数下标 8；
  - private `(String, Typeface, int, int, boolean, float, float, Rect, boolean)`，Rect 在参数下标 7。
- 26 键只记录单字母主键帽；9 键记录 `@#/ABC/.../WXYZ`；最新矩形覆盖旧矩形，矩形未变则直接返回。
- 同时写入 `ThemeManager.sKeyRects`，供原 `drawSwipeLabel` 使用。
- 键盘类型 `Bridge.currentKbdType()` 缓存 150ms；触摸 DOWN 时 `refreshKbdType()` 强制刷新。

### 3.3 下滑动作与上滑符号

- Hook `KeyboardView.onTouchEvent(MotionEvent)` before：
  - DOWN：记录起点与键码；已配置动作或自定义符号的键进入候选手势；
  - MOVE：向下达到 `swipe_down_threshold` 或向上达到阈值时，把当前 MOVE 替换为合成的 `ACTION_CANCEL` 交给原宿主，以取消原生按键；
  - UP：调用供体 `SwipeManager.handleSwipe(1,x,y)` 执行自定义指令/21 项动作并收尾拼音；上滑符号由 `Bridge.stopInputAndCommitPinyin()` + `InputConnection.commitText(symbol,1)` 提交；
  - 多指/数字板不触发。
- 上滑符号外观：private `drawText` before 中识别键帽上方小副符号，按 `KeyMap.ownerAt` 找所属键；仅当面积 ≤ 主键矩形 90% 且中心位于主键上方 66% 区域时替换为 `swipe_symbol_display_<code>` 或 `swipe_symbol_<code>`，并应用字号/偏移/浅深色。
- 下滑标签：public `drawText` after 中，当 `show_swipe_label=true` 时调用缓存的 `ThemeManager.drawSwipeLabel(KeyboardView,String,Rect)`；`ThreadLocal DRAWING_LABEL` 防递归。

### 3.4 宿主兼容字段（供体运行时 smali → 官方 1.5.10）

`tools/build-swipe-dex.py` 的 `REPLACEMENTS`：

| 供体 1.5.6 编译时引用 | 官方 1.5.10 实际 |
| --- | --- |
| `ImeService.F:LInputView;` | `ImeService.O:LInputView;` |
| `InputView.c:LInputViewRoot;` | `InputView.d:LInputViewRoot;` |
| `InputViewRoot.r:Z` | `InputViewRoot.s:Z` |
| `IAppGlobals$a.y()Z` | `IAppGlobals$a.z()Z` |

其他直接依赖（新版需复核）：

- `KeyboardJni.getKeyboardJni()/getService()/getCurrentKbdType()/stopInputAndCommitPinyin()/getUntranslatedText()`；
- `ImeService.getCurrentInputConnection()/getCurrentInputEditorInfo()/getApplicationContext()`；
- `InputViewRoot` 类型存在；`IAppGlobals.a.getContext()`。

### 3.5 资源 ID 自动迁移

- 脚本读取供体解包目录与官方新版 `res/values/public.xml`，按 `(type,name)` 映射旧 ID → 新 ID；
- 1.5.6→1.5.10 共 **42 个 ID、91 处**字面量被替换，如 `keyboard_whole`、`keyboard_whole_llm`、候选/表情/气泡/工具栏资源；
- 旧 `id/swipe_settings` 新版不存在，仅 `SwipeClickListener` 使用，主线不依赖。

### 3.6 设置页与备份

- `tools/build-swipe-dex.py` 直接重写 `SwipeSettingsUI.createSettingsUI(Activity)`：只调用
  `create26KeySettings`、`createSwipeLabelSettings`、`createExtraSettings`、`SettingsAugment.addBackupSection`；不再生成顶部声明及 8 个已删除分类。
- `createExtraSettings` 末尾注入开关 `landscape_numeric_fullwidth`，标题“横屏9键数字全宽（重启输入法生效）”。
- `SettingsAugment.addBackupSection` 同时把根布局顶部 padding 设为 `status_bar_height + 48dp`，避免第一项落入系统栏触摸区。
- 备份 JSON 格式 `format=doubao-swipe-backup, version=1`；筛选键：数字/字母键码、`label_`、`swipe_symbol_`、`swipe_custom_command_`、`swipe_label_`、`swipe_down_threshold`、`show_swipe_label`、`english_single_char_mode`。
- SAF 返回通过 Hook `Activity.onActivityResult` 交给 `SettingsAugment`，不依赖旧 `SwipeSettingsActivity`。

### 3.7 设置承载 Activity

- 常量 `RuntimeBootstrap.SETTINGS_ACTIVITY = com.bytedance.android.input.z_link.impl.ImeZLinkDeepLinkActivity`；
- 该 Activity 主进程、exported、plain Activity；特殊 extra `work.doubao.gesture.OPEN_SETTINGS=true`。
- before `onCreate`：`setTheme(applicationInfo.theme)`；Hook `Activity.finish` 拦截它原本的立即结束；after `onCreate` 调 `SwipeSettingsUI.createSettingsUI(activity)`；失败 Toast 并放行 finish；`onDestroy` 清引用。
- 官方 `SettingsActivityNext` 不再用于本模块，`:Setting` 只注入“关于”页入口。

### 3.8 关于页入口

- Hook `com.bytedance.android.input.fragment.settings.AboutFragment.onCreateView(LayoutInflater,ViewGroup,Bundle)` after；
- 找 `R.id.dev_options_info`（`getIdentifier`），在其父容器后插入 `OListItemGeneral`，`setTitleString("下滑手势")`，失败回退 TextView；
- 点击启动上面的主进程 Activity。

### 3.9 剪贴板自动关闭（2.1.3）

- Hook `com.bytedance.android.input.keyboard.ClipboardHistory.e0.onClick(View)` after；
- 真实字段 `a:I`（jadx 显示 `f8429a`）；仅 `a==0` 且 `clipboard_auto_close=true`；
- 从点击 View 沿 `getParent()` 找 `InputViewRoot`；
- 反射调用 `InputViewRoot.N0(false, 0, false, new u2(root,false))` 隐藏 `ClipboardCommonPhraseContainer`。

### 3.10 横屏 9 键数字全宽（2.1.6）

**Java 层**

- 新官方把旧 `InputViewRoot.S()Z` / `z()String` 改名为 `e0()Z` / `G()String`；
- Hook `e0()` after：原返回 true 时调 `G()` 取 `KeyboardJni.getBoardEventName()`，若为 `key_number` / `key_number_from26`（或读取失败）则返回 false；
- 从而 `t0()` 不创建/不显示 `Pinyin9SplitCandidateView`（左侧 6×4 大符号面板）。

**native 层**

- 目标库 `libkeyboard.so`，导出符号（1.5.10）：
  - `_ZN2ui12NumberLayout6SetPosERKNS_7CUIRectEb` @ `0xa44edc`
  - `_ZN2ui25IsLandscape26SplitEnabledEv` @ `0xa31368`
- `NumberLayout::SetPos` 前 `0x1000` 字节内唯一匹配：
  - `asr w24,w8,#1`，机器码 `0x13017D18`（偏移 `+0x5e0`）→ `mov w24,w8`，机器码 `0x2A0803F8`；
  - `csel w21,w8,w23,ne`，机器码 `0x1A971115`（偏移 `+0x664`）→ `mov w21,w23`，机器码 `0x2A1703F5`。
- `IsLandscape26SplitEnabled` 首 8 条指令内匹配 `ldrb w0,[x8,#0xcb0]`：
  - 旧版机器码 `0x3961A100`；新版 **`0x3972C100`**（函数 `+0x4`）→ `mov w0,wzr`，`0x2A1F03E0`。
- 现有 `libdoubao_ime_patch.so` 来自旧模块，已把其中 Split 特征立即数从 `0x3961` 改为 `0x3972`（文件偏移 `0xec8`，指令 `movk w8,#0x3972,lsl #16`，字 `0x72A72E48`）。
- Java 端在核心 Hook 全部装完并 `started=true` 后加载 native；候选路径包含：
  `System.loadLibrary`、ClassLoader `zip file` 路径、`assets/xposed_init`/`AndroidManifest.xml` 资源 URL、`ProtectionDomain`、模块 `nativeLibraryDir`、`DexPathList.nativeLibraryDirectories`（数组/Iterable）。

## 4. 下次输入法升级的适配流程

1. **保留旧版环境**：不要覆盖当前可用的 1.5.10 解包目录与已签名 APK；新版本单独解包到新目录。
2. **解包新版**：
   ```powershell
   apktool d <新apk> -o work\new-apktool -f
   jadx -d work\new-jadx <新apk>
   ```
3. **先跑静态体检**：
   ```powershell
   python tools\check-target-anchors.py `
     --apktool-dir work\new-apktool `
     --libkeyboard work\new-apktool\lib\arm64-v8a\libkeyboard.so
   ```
   看 `[MISSING]` / `[MISMATCH]`。没有报错才继续；有报错按第 5 节逐项重定位。
4. **更新资源映射**：把新版 `res/values/public.xml` 传给 `build-swipe-dex.py --target-public`，重新生成 `app/src/main/resources/swipe.dex`。
5. **更新 Java 锚点**：按第 5 节重新定位后修改 `RuntimeBootstrap.java`；若是供体 smali 的宿主字段变化，修改 `build-swipe-dex.py` 的 `REPLACEMENTS`。
6. **更新 native 特征**：若 `libkeyboard.so` 的 SetPos/Split 指令变化，用 capstone/objdump 在新符号函数内重新找等价指令；旧 `.so` 只能改立即数，寄存器/指令形式变化时需重写 native 补丁库（旧思路：`mprotect RWX → 校验原字 → 写新字 → clear_cache → RX`）。
7. **构建与验证**：
   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File tools\sign-release.ps1
   ```
   必须保持 `applicationId=work.doubao.gesture`、递增 `versionCode`、使用原 `keystore/`。
8. **真机分步启用**：
   - 先确认模块能注入、下滑/标签/关于入口正常；
   - 再确认剪贴板自动关闭；
   - 最后确认横屏数字全宽；若 native 有异常，先发不含 native 加载的稳定版，再单独调 native。

## 5. 新版失效时的定位速查

| 现象 | 优先检查 |
| --- | --- |
| 整个模块不生效、关于入口消失 | LSPosed 是否启用/作用域；APK 签名/包名；`assets/xposed_init`；`LegacyEntry` 是否加载；是否同时启用了旧 `com.doubaoime.patch` |
| 下滑/标签全失效但模块启动页能开 | `RuntimeBootstrap.start` 是否 `started=true`；内嵌 dex 是否被内容哈希缓存正确加载；`KeyboardView.drawText/onTouchEvent` 签名；`KeyMap` 是否收到主键帽 |
| 下滑能触发但键位错/消失 | `drawText` 重载是否变化；主键帽文字/矩形是否仍由这两个方法传入；`KeyMap.isMainCaption` 规则；`ThemeManager.sKeyRects` |
| 上滑符号不改写 | private `drawText` 签名/参数下标；副符号矩形是否落在主键上方区域；`Bridge.hasSwipeSymbols`；`swipe_symbol_*` 是否进入 `Bridge.CONFIG` |
| 设置页打不开/闪退 | 承载 Activity 是否仍导出且在主进程；`Activity.finish` 拦截是否生效；`SettingsActivityNext` 不要再注入重运行时 |
| 设置页能开但文案/分类旧 | dex 缓存哈希是否更新；`swipe.dex` 是否为新构建；`SwipeSettingsUI.createSettingsUI` 是否仍被正确重写 |
| 剪贴板自动关闭失效 | `ClipboardHistory.e0` 类名/字段 `a`/`onClick`；`InputViewRoot.N0` 签名；`u2(InputViewRoot,boolean)` 构造器；`clipboard_auto_close` 配置 |
| 横屏左侧 6×4 面板还在 | `InputViewRoot.e0()Z`/`G()String` 是否仍存在；`G()` 返回键盘名是否仍为 `key_number`/`key_number_from26`；开关是否开启并重启 |
| 左侧面板没了但数字仍半宽/顶部符号栏还在 | native 库是否加载成功（日志 `landscape native loaded`）；`libkeyboard.so` 导出符号；SetPos/Split 指令特征是否变化；模块 APK 是否包含并解压 `libdoubao_ime_patch.so` |

日志标签：

- `DoubaoGesture`：模块启动、Hook 安装、native 加载、hybrid（旧实验版）等；
- `LSHook`：供体运行时（主线基本不安装）；
- `DoubaoImePatch`：native 符号查找/补丁结果；
- `AndroidRuntime`：进程崩溃栈。

## 6. 不要做的事

- 不要把 2.2.0 混合触摸闸门合并进稳定主线；
- 不要在 `:Setting` 进程加载 `swipe.dex` 或 native；
- 不要在核心 Hook 安装前加载 native；
- 不要同时启用旧 `com.doubaoime.patch`；
- 不要更换签名密钥或 `applicationId`；
- 不要删除 `keystore/doubao-gesture-release.jks` 与 `keystore/keystore.properties`；
- 不要直接把新 `public.xml` 的映射写死在代码里，继续通过脚本按名称自动映射。
