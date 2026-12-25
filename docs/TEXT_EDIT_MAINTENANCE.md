# 豆包下滑手势「文字编辑」功能维护说明

> 适用基线：`2.1.53`（`versionCode 20063`）
>
> 项目目录：`C:\Users\Administrator\Desktop\豆包下滑LSP源码\DoubaoGestureLSP`
>
> 仓库内同步副本：`docs/TEXT_EDIT_MAINTENANCE.md`。
> 本文用于豆包输入法更新后，快速判断文字编辑功能失效原因并恢复适配。

## 1. 功能目标与边界

- 在豆包原生工具栏中复用「说完即发」槽位 `btn_toolbar_voice_send` 显示「文字编辑」。
- 不占用原生「智能整理」，保证两者可以同时存在。
- 面板挂到豆包原生键盘子面板容器中，不能直接盖到整个 DecorView 上，否则会遮挡工具栏。
- 面板中的「剪贴板」必须打开豆包原生剪贴板，不维护模块自己的剪贴板历史。
- 文字编辑支持：方向移动、选择模式、移到开头/末尾（开头/结尾）、全选、删除（白底）、长按连发、删除键上滑清空、空格、回车、复制、剪切、粘贴、原生剪贴板。
- 竖屏使用「实心圆盘 + 底部四键 + 右侧 2×3」面板；横屏使用 3 行 × 6 列网格（底部空格跨 2 列）。
- 面板打开时，第一次点击原生工具栏只负责退出文字编辑，不执行被点击图标的功能；第二次点击才执行原生功能。
- 当前仅对使用 Java `swipe.dex` 的运行环境启用，即豆包输入法 `versionCode >= 100511012`（1.5.11+）。1.5.10 的旧运行时跳过文字编辑。

## 2. 关键文件

| 文件 | 作用 |
| --- | --- |
| `app/src/main/java/swipe/TextEditPanel.java` | 文字编辑核心：工具栏注入、图标、面板布局、触摸拦截、编辑动作、横竖屏布局 |
| `app/src/main/java/work/doubao/gesture/runtime/RuntimeBootstrap.java` | 安装所有 Xposed Hook，尤其是 `installTextEditPanelHooks()` |
| `app/src/main/java/swipe/FunctionManager.java` | 下滑动作表注册 `textedit`，动作索引 22 |
| `app/src/main/java/swipe/SwipeSettingsUI.java` | 「附加功能」中的原生工具栏显示开关 |
| `app/src/main/java/swipe/Resolved.java` | 原生键盘根布局、候选栏等公共资源 ID 与锚点 |
| `app/src/test/java/work/doubao/gesture/runtime/TextEditPanelTest.java` | 关键入口和 Hook 方法的源码断言 |
| `tools/sign-release.ps1` | 测试、Release 构建、签名、zipalign、SHA-256 |

## 3. 总体调用链

```text
下滑动作 / 侧栏按钮
  └─ FunctionManager case 22
       └─ TextEditPanel.toggle(context)
            └─ doOpen(context)
                 ├─ 找到 keyboard_main_container_area
                  ├─ 构建竖屏圆盘或横屏 3×6 网格面板
                 ├─ 调用 InputViewRoot.L0(content, true) 显示
                 └─ positionOverlay() 保留顶部原生工具栏

豆包原生工具栏按钮
  └─ CandidateIdleView.W(name, ...)
       ├─ 面板打开：关闭并消费第一次点击
       └─ name == btn_toolbar_voice_send：打开/收起文字编辑

豆包原生工具栏定制
  ├─ fm.d$a 解析工具栏配置
  ├─ OptionItemView 显示宫格名称/图标
  ├─ y7.q 处理拖拽、移除、加回
  └─ y7.u 处理按钮显示开关
```

## 4. 入口注册

### 4.1 下滑动作

`FunctionManager.java`：

- `ACTION_MAP` 末尾有 `"textedit"`，当前索引为 22。
- `ACTION_NAMES` 对应显示「文字编辑」。
- `case 22:` 调用 `TextEditPanel.toggle(...)`。
- `ACTION_COUNT` 当前为 23。

如果以后新增其他下滑动作，必须同步维护 `ACTION_MAP`、`ACTION_NAMES`、`ACTION_COUNT` 和 `case` 索引，不能只改其中一个。

### 4.2 附加功能开关

`SwipeSettingsUI.java`：

- 文案：「原生工具栏显示『文字编辑』图标」。
- 配置键：`TextEditPanel.CFG_TOOLBAR_ICON = "text_edit_toolbar_icon"`。
- 默认开启：只有配置值为字符串 `"false"` 时才关闭。

## 5. 原生工具栏集成

### 5.1 复用「说完即发」槽位

`TextEditPanel.NATIVE_TOOLBAR_BUTTON`：

```java
public static final String NATIVE_TOOLBAR_BUTTON = "btn_toolbar_voice_send";
```

这是整个功能的关键。不要把槽位改回「智能整理」，否则智能整理会再次消失。

### 5.2 注入工具栏配置

`RuntimeBootstrap.installTextEditPanelHooks()` Hook 以下位置：

- `fm.d$a.a()`：默认工具栏配置。
- `fm.d$a.b(String)`：持久化配置解析。
- 返回值交给 `TextEditPanel.injectToolbarConfig(...)`。

`injectToolbarConfig(...)` 当前依赖的混淆结构：

| 位置 | 字段/方法 | 含义 |
| --- | --- | --- |
| `fm.d$a` | `a` | 工具栏按钮列表 |
| `fm.d$a` | `b` | 对齐方式 |
| `fm.b` | `a` | 按钮 key |
| `fm.b` | `b` | 图标资源 ID |
| `fm.b` | `c` | 是否显示 |
| `fm.b` | `d` | 禁用图标资源 ID |

注入规则：

- 默认把文字编辑放到列表首位。
- 用户拖拽过后，`PREF_USER_ORDERED=true`，保留用户顺序。
- 用户从工具栏移除后，`PREF_REMOVED=true`，不强制加回。
- 从宫格加回后，恢复显示并清除移除状态。

状态保存在：

```text
SharedPreferences: doubao_text_edit_toolbar_state
button_key / removed / user_ordered
```

如果豆包更新后类名或字段名变化，通常表现为图标消失、位置重置、无法从宫格加回或重复出现。

### 5.3 图标替换（2.1.52 调整）

Hook 位置：

```text
CandidateIdleView.t(ImageView, fm.b, boolean, boolean, boolean)
```

执行完成后判断 `fm.b.a == btn_toolbar_voice_send`，调用：

```text
TextEditPanel.applyToolbarIcon(ImageView, String)
```

它只替换原生 ImageView 的图标，不替换整个按钮 View，因此原生长按、拖拽和排序包装仍然保留。图标绘制在 `drawCursorIcon(...)`，尺寸与线宽与原生工具栏图标保持一致（drawable 约占 ImageView 去 5dp padding 后的可视区），选中态仅图标变蓝，不要画外圈大圆环。

### 5.4 宫格名称与图标

Hook 位置：

```text
com.bytedance.android.input.OptionItemView.setIdKey(String)
com.bytedance.android.input.OptionItemView.setLabel(String)
com.bytedance.android.input.OptionItemView.setIcon(int)
```

回调：

- `TextEditPanel.onToolbarGridItem(...)`
- `TextEditPanel.onToolbarGridLabel(...)`
- `TextEditPanel.onToolbarGridIcon(...)`

作用是把原生宫格里的 `btn_toolbar_voice_send` 同步显示为「文字编辑」，避免移除后加回时仍显示「说完即发」。

### 5.5 拖拽、移除、加回

Hook 位置：

- `y7.q.a(List)`：用户拖拽排序，调用 `onToolbarReordered(...)`。
- `y7.q.b(String)`：移除按钮，调用 `onToolbarButtonVisibilityChanged(name, false)`。
- `y7.u.f(String, boolean)`：工具栏显隐开关，调用 `onToolbarButtonVisibilityChanged(name, added)`。

如果原生工具栏还能定制，但文字编辑顺序无法保存或减号移除后自动回来，优先检查这三处。

## 6. 点击、退出与防误触

这是历史上最容易回归的部分，涉及两处 Hook，不能删掉其中任何一处。

### 6.1 `CandidateIdleView.W` 点击入口

Hook：

```text
CandidateIdleView.W(String, boolean)
```

顺序：

1. 如果 `consumeToolbarClickSuppression()` 为真，直接 `setResult(null)`，不执行原生功能。
2. 如果面板已打开且点击的不是文字编辑，先 `closeTextEditPanel()`，再 `setResult(null)`。
3. 如果 `CandidateIdleView.k == 0` 且点击 `btn_toolbar_voice_send`，调用 `handleToolbarButtonClick(...)` 打开或收起文字编辑。
4. 其他情况保持豆包原行为。

### 6.2 `dispatchTouchEvent` 第一次点击拦截

Hook：

```text
CandidateIdleView.dispatchTouchEvent(MotionEvent)
```

面板打开时：

- `ACTION_DOWN` 到来，立即关闭面板。
- 设置 `consumeToolbarTouch=true` 和 `suppressNextToolbarClick=true`。
- 本次 DOWN/MOVE/UP/CANCEL 全部消费，不再交给原生图标。
- 随后的 `W` 点击入口看到 suppression 标记，再次消费点击。
- 用户下一次重新按下工具栏图标时，才会执行目标原生功能。

这正是「第一次点击只退出，第二次才执行功能」的实现。若豆包更新后出现“点一下直接进了别的功能”，先检查 `dispatchTouchEvent` 和 `W` 是否仍成功 Hook。

### 6.3 其他自动关闭时机

- 进入工具栏定制模式：`CandidateIdleView.setMode(int, boolean)` 第一个参数非 0。
- 键盘隐藏：`InputMethodService.onWindowHidden()`。
- 结束输入视图：`InputMethodService.onFinishInputView(boolean)`。
- 切换输入框、宿主重建候选栏、原生子面板切换等路径也会通过生命周期回调关闭或重新定位。

## 7. 面板挂载与定位

`TextEditPanel.doOpen(...)` 顺序：

1. `resolveKeyboardRoot()` 找到 `keyboard_whole`。
2. `resolveInputViewRoot(...)` 找到 `InputViewRoot`。
3. `resolveMainContainer(...)` 找 `RES_MAIN_CONTAINER = 0x7f0a04b0`，即 `keyboard_main_container_area`。
4. `resolveToolbar(...)` 找 `RES_NATIVE_CANDIDATE_BAR = 0x7f0a058c`。
5. `resolveKeyboardView(...)` 优先读 `InputViewRoot.o`，兜底按类名找 `KeyboardView`。
6. 把面板加入主容器。
7. `showSubView(inputRoot, content)` 反射调用 `InputViewRoot.L0(ViewGroup, boolean)`，用豆包自己的子面板机制显示。
8. 关闭时 `restoreKeyboard()` 再用 `L0` 切回原键盘 View。

定位逻辑在 `positionOverlay()`：

- 面板宽度跟随父容器。
- `topMargin = 原生工具栏高度`。
- 面板高度 = 父容器高度 - 工具栏高度。
- 小三角指示器按文字编辑图标在窗口中的实际位置计算。

如果豆包更新后出现“面板盖住工具栏”“底部露出键盘”“面板只剩一半”，优先核对：

- `RES_MAIN_CONTAINER`
- `RES_NATIVE_CANDIDATE_BAR`
- `Resolved.RES_KEYBOARD_WHOLE`
- `InputViewRoot.o`
- `InputViewRoot.L0(ViewGroup, boolean)`
- `InputViewRoot.E()` 工具栏高度兜底

## 8. 布局规则

### 8.1 竖屏（2.1.51 新版）

`buildPanelContent(context)` 外层使用 `PanelColumnLayout`（上方 3 行 + 底部 1 行严格等高、等间距）：

- 左侧圆盘方向盘：实心圆盘（`PadDiscView`）+ 黑色圆角实心三角（上、下、左、右）+ 中央「选择」圆钮（`SelectCircleView`）。
- 右侧 2×3 网格：第 1 行「全选 / 删除」，第 2 行「复制 / 空格图标」（1 号位），第 3 行「粘贴 / 回车图标」（2 号位）。
- 底部一排：「开头」「结尾」（位于圆盘正下方，平分圆盘宽度），「剪切」「剪贴板」（与右侧上方两列严格对齐）。
- 删除键为白底（`cardColor` 浅色模式下 `Color.WHITE`）深色退格图标，保留长按连发与上滑清空；「空格」支持长按连发。
- 方向盘使用 `ScaledSquareLayout`，设计尺寸 170dp；可用高度不足时内部控件整体等比缩放，不要只缩小外框。

### 8.2 横屏

`buildLandscapePanelContent(context)`：

- 第一行：空白格（留空不可点）、上、空白格（留空不可点）、全选、复制、删除（白底图标）。
- 第二行：左、选择、右、剪切、粘贴、回车（文字）。
- 第三行：移到开头、下、移到末尾、空格（文字，横跨第 4~5 两列）、剪贴板（文字）。
- 6 列等宽、3 行严格等高（通过 addLandscapeRow 的 spans 数组分配列宽）。
- 空格在竖屏用圆角横向长条图标，在横屏用「空格」文字并支持长按连发；横屏回车为「回车」文字，与「剪贴板」上下互换（2.1.53 调整）。

方向判断由 `resolveOrientation(...)` + `contextForOrientation(...)` 统一处理：

1. 首选 `orientationFromWindowManager(...)`（向 `WindowManager.getDefaultDisplay().getRealMetrics()` 查询显示器实时物理宽高，`widthPixels` vs `heightPixels`）。不要用工具栏 `CandidateIdleView.getContext()` 或 `ImeService.getResources()` 判断方向：前者由 `IAppGlobals.d(...)` 经 `createConfigurationContext` 创建，是固定配置快照（`InputViewRoot.onConfigurationChanged` 只手改 `orientation` 字段，`screenWidthDp/HeightDp` 仍是旧值），后者在某些路径会被宿主延迟调用 `Service.onConfigurationChanged` 而短暂停留旧方向。
2. `orientationFromConfig(...)` 先看 `screenWidthDp` 与 `screenHeightDp` 的大小关系，再看 `orientation` 字段。原因：`InputViewRoot.onConfigurationChanged` 会直接改 `Configuration.orientation` 字段而不改 `screenWidthDp/screenHeightDp`，只读 `orientation` 字段可能读到不一致的状态。
3. 不要用面板所在容器（`keyboard_main_container_area`）的 `width > height` 判断：竖屏键盘的子面板区域本身也是宽大于高的扁平矩形。
4. 面板打开期间通过 `ImeService.onConfigurationChanged` 与 `InputViewRoot.onConfigurationChanged` 钩子通知 `TextEditPanel.onConfigurationChanged`：方向变化时延迟 80ms 按新方向重建面板（保留选择模式状态），方向未变则不重建。

## 9. 编辑动作实现

所有编辑动作通过 `KeyboardJni.getService()` 取当前 `InputConnection`，集中在 `TextEditPanel.java` 下半部分。

| 动作 | 实现 |
| --- | --- |
| 左/右移动 | `KEYCODE_DPAD_LEFT` / `KEYCODE_DPAD_RIGHT`；选择模式用 `setSelection` |
| 上/下移动 | `KEYCODE_DPAD_UP` / `KEYCODE_DPAD_DOWN`；选择模式带 `META_SHIFT_ON` |
| 移到开头/末尾 | `KEYCODE_MOVE_HOME` / `KEYCODE_MOVE_END`；选择模式带 Shift |
| 全选 | `performContextMenuAction(android.R.id.selectAll)` |
| 删除 | 有选区时 `commitText("", 1)`，否则发送 `KEYCODE_DEL` |
| 上滑清空 | 先全选并删除，再 `deleteSurroundingText(1000000, 1000000)` |
| 复制 | 读取选区写入系统剪贴板；无选区走原生 copy |
| 粘贴 | `FunctionManager.Paste()` |
| 空格 | `commitText(" ", 1)`，长按连发 |
| 回车 | 发送 `KEYCODE_ENTER`，失败回退 `commitText("\n", 1)` |
| 剪切 | `FunctionManager.Cut()` |
| 剪贴板 | 先 `closeNow()`，再 `FunctionManager.Clipboard()` 打开豆包原生剪贴板 |

长按连发由 `bindAction(..., repeatable=true, ...)` 实现：

- 按下立即执行。
- 320ms 后开始每 55ms 重复。
- 抬起或取消时停止。

删除键额外记录按下时的 `RawY`，上滑超过 28dp 后松开触发 `deleteAll()`。

## 10. 故障对照表

先看日志：

```powershell
adb logcat -c
adb logcat -s DoubaoGesture
```

### 10.1 完全没有文字编辑图标

可能原因：

1. 豆包为 1.5.10，走 `swipe_1_5_10.dex`，日志有 `text edit panel skipped on legacy runtime`。
2. `fm.d$a` 或 `fm.b` 类名/字段变化，日志有 `text edit config hook skipped` 或 `text edit inject config`。
3. 用户曾移除该按钮，`PREF_REMOVED=true`。
4. 图标 Hook `CandidateIdleView.t(...)` 签名变化，日志有 `text edit icon hook skipped`。

处理：

- 核对当前豆包 `versionCode`。
- 反编译新包，确认按钮 key 是否仍为 `btn_toolbar_voice_send`。
- 检查 `fm.d$a`、`fm.b` 的字段和构造器。
- 在工具栏定制宫格里查找「文字编辑」，确认是否只是被用户移除。

### 10.2 有图标，点击没反应

可能原因：

- `CandidateIdleView.W(String, boolean)` 改名或参数变化。
- `CandidateIdleView.k` 字段不再是模式字段。
- `TextEditPanel.handleToolbarButtonClick(...)` 反射失败。
- `doOpen()` 找不到主容器或 `InputViewRoot`。

日志关键词：

```text
text edit toolbar click
text edit show sub view
text edit toolbar inject
```

### 10.3 第一次点击图标直接触发原生功能

检查：

- `CandidateIdleView.dispatchTouchEvent(MotionEvent)` 是否成功 Hook。
- `CandidateIdleView.W(String, boolean)` 是否成功 Hook。
- `interceptToolbarTouch(...)` 是否仍先关闭并设置 suppression。
- `consumeToolbarClickSuppression()` 是否仍在 `W` Hook 最开始执行。

这两处是成对设计，不能只保留一处。

### 10.4 面板盖住顶部工具栏，或底部露出键盘

检查：

- `keyboard_main_container_area` 的资源 ID 是否变化。
- 原生候选栏 `RES_NATIVE_CANDIDATE_BAR` 是否变化。
- `InputViewRoot.L0(ViewGroup, boolean)` 是否仍为原生子面板切换入口。
- 是否错误地直接把面板加到 DecorView。

### 10.5 剪贴板不是豆包原生的

确认 `toggleClipboardPanel()` 仍是：

```java
closeNow();
FunctionManager.Clipboard();
```

不要改回模块自建的剪贴板列表。

### 10.6 智能整理消失

确认 `NATIVE_TOOLBAR_BUTTON` 仍为：

```text
btn_toolbar_voice_send
```

如果改到了智能整理对应的 key，就会重新占用智能整理。

### 10.7 无法拖拽排序、移除后自动回来、宫格名称不对

检查：

- `y7.q.a(List)`：拖拽排序。
- `y7.q.b(String)`：移除。
- `y7.u.f(String, boolean)`：显隐开关。
- `OptionItemView.setIdKey/setLabel/setIcon`：宫格名称与图标。

日志关键词：

```text
text edit toolbar reorder
text edit toolbar listener hook skipped
text edit toolbar toggle hook skipped
text edit grid hook skipped
text edit grid label
```

### 10.8 方向箭头消失或横屏错位

不要只缩小正方形外框。方向盘必须保持整套等比缩放：

- 外层：`ScaledSquareLayout`
- 内部设计尺寸：170dp
- 所有子控件随同一个 `padStage` 一起缩放

横屏最终方案是 `buildLandscapePanelContent(...)` 的 3 行 × 6 列网格（`LandscapeRowLayout` + `addLandscapeRow`），不要退回旧圆盘横屏布局或 `LinearLayout` 权重分栏。

### 10.9 删除键上滑清空无效

检查：

- `buildIconCell(..., repeatable, action, swipeUp)` 是否传入 `deleteAll()`。
- 横屏和竖屏两套布局都要传。
- `bindAction(...)` 的 28dp 阈值与 `ACTION_MOVE/UP` 逻辑是否仍在。

## 11. 豆包输入法更新后的适配步骤

### 第一步：确认是不是宿主结构变化

1. 安装新版豆包输入法并强停重启。
2. 确认模块仍启用、作用域仍勾选豆包输入法。
3. 抓日志，看是否出现某个 `... hook skipped`。
4. 临时关闭再开启「原生工具栏显示『文字编辑』图标」测试。

### 第二步：反编译新版豆包 APK

推荐使用 jadx 查看 Java 结构和字符串，使用 apktool 查看资源 ID。

重点搜索：

```text
CandidateIdleView
btn_toolbar_voice_send
OptionItemView
InputViewRoot
keyboard_main_container_area
```

### 第三步：逐项核对锚点

| 功能 | 当前锚点 |
| --- | --- |
| 工具栏刷新 | `CandidateIdleView.l0(String)` |
| 工具栏点击 | `CandidateIdleView.W(String, boolean)` |
| 工具栏模式字段 | `CandidateIdleView.k` |
| 工具栏按钮创建 | `CandidateIdleView.t(ImageView, fm.b, boolean, boolean, boolean)` |
| 备用刷新 | `CandidateIdleView.p0(int, CandidateIdleView$e, String)` |
| 进入定制模式 | `CandidateIdleView.setMode(int, boolean)` |
| 配置默认值 | `fm.d$a.a()` |
| 配置解析 | `fm.d$a.b(String)` |
| 按钮模型 | `fm.b`，字段 `a/b/c/d` |
| 宫格项 | `OptionItemView.setIdKey/setLabel/setIcon` |
| 拖拽与移除 | `y7.q.a(List)`、`y7.q.b(String)` |
| 按钮显隐 | `y7.u.f(String, boolean)` |
| 原生子面板显示 | `InputViewRoot.L0(ViewGroup, boolean)` |
| 键盘 View | `InputViewRoot.o` |
| 工具栏高度兜底 | `InputViewRoot.E()` |

### 第四步：更新代码

1. 修改 `RuntimeBootstrap.installTextEditPanelHooks()` 中的类名、方法名和参数类型。
2. 修改 `TextEditPanel.java` 中的资源 ID、按钮 key、字段名或构造器。
3. 如按钮 key 换了，先确认新 key 不会占用「智能整理」。
4. 如原生子面板方法改名，只改 `showSubView()` 和 `restoreKeyboard()` 的反射入口。
5. 更新 `TextEditPanelTest` 中的关键字符串断言。
6. 如果宿主改了 `OptionItemView` 字段，优先改 `onToolbarGridIcon()` 的字段名。

### 第五步：构建与真机回归

```powershell
cd "C:\Users\Administrator\Desktop\豆包下滑LSP源码\DoubaoGestureLSP"
powershell -NoProfile -ExecutionPolicy Bypass -File tools\sign-release.ps1
```

中文路径会自动镜像到 `D:\DSH-gongzuo\DoubaoGestureLSP` 构建，再把 APK 复制回 `dist`。

必须回归：

1. 工具栏默认显示文字编辑，且「智能整理」仍存在。
2. 点击文字编辑可打开面板，面板不遮挡顶部工具栏。
3. 工具栏拖拽换位、减号移除、宫格加回。
4. 面板打开后点其他图标：第一次只退出，第二次才执行原生功能。
5. 方向键长按连发、选择模式、全选、删除、上滑清空。
6. 复制、粘贴、换行、打开豆包原生剪贴板。
7. 竖屏圆盘和横屏 3×6 网格布局。
8. 暗色模式、切换输入框、隐藏键盘后的自动关闭。

## 12. 版本升级、发布与备份清单

每次发布前同步修改：

1. `app/build.gradle`：`versionCode`、`versionName`
2. `tools/sign-release.ps1`：`$version`
3. `UpdateChecker.java`：`CURRENT_VERSION`
4. `README.md`：标题版本号
5. 新增 `docs/CHANGELOG-<版本>.md`

发布步骤：

1. 运行 `tools\sign-release.ps1`。
2. 确认测试、Release、v2/v3 签名、zipalign 全部通过。
3. 提交 Git，创建版本标签并推送 `main` 和标签。
4. 在 GitHub Release 上传 `dist\DoubaoGestureLSP-<版本>.apk`。
5. 运行 `powershell -NoProfile -ExecutionPolicy Bypass -File tools\local-backup.ps1`，自动在 `../backups/<版本>/`（即 `C:\Users\Administrator\Desktop\豆包下滑LSP源码\backups\<版本>\`）生成：
   - 精简源码快照 `DoubaoGestureLSP-<版本>-source.zip`（不含 `keystore/` 与 `app/libs/host/`）
   - 签名 APK
   - `SHA256SUMS-<版本>.txt`
   - `备份说明.txt`

私钥 `keystore/` 与编译桩 `app/libs/host/` 在所有版本中完全相同，统一存放一份在 `backups\_shared\`（含私钥，不能上传到公开 GitHub，切勿删除）。还原任一历史快照后，从 `_shared\` 把 `keystore` 和 `host` 复制回对应目录即可离线构建。若签名证书变更，执行 `tools\local-backup.ps1 -SyncShared` 更新共享目录。

## 13. 修改红线

- 不要重新占用「智能整理」槽位。
- 不要把文字编辑面板直接加到 DecorView。
- 不要删除第一次点击的触摸拦截与点击抑制。
- 不要改回模块自建剪贴板。
- 不要用容器宽高判断横竖屏。
- 不要只缩放方向盘外框。
- 不要把 `installTextEditPanelHooks()` 扩大到 1.5.10 旧运行时而不验证其类结构。
- 不要把 `keystore/` 或包含私钥的完整备份上传到公开仓库。

## 14. 当前发布与备份

- GitHub Release：`https://github.com/screaminrain/doubao-gesture-lsp/releases/tag/v2.1.53`
- 当前 APK：`dist\DoubaoGestureLSP-2.1.53.apk`
- 本地备份根目录：`C:\Users\Administrator\Desktop\豆包下滑LSP源码\backups\`（每个版本一个子目录）
- 关键本地资产（均已被 `.gitignore` 忽略，切勿上传公开仓库）：
  - `keystore/`：签名私钥与密码配置，换电脑或重装前务必备份；丢失后无法覆盖安装旧版。
  - `app/libs/host/`：从豆包输入法 1.5.11 提取的编译桩 jar，本机编译与单元测试需要，不随 Git 仓库分发。

如果下次功能失效，先保留新版本豆包的完整日志，再按「故障对照表 → 反编译核对锚点 → 更新反射入口 → 真机回归」的顺序处理，不要先大范围重写面板逻辑。





