# 豆包下滑手势 2.1.29 维护要点

## 1. 2.1.28 修复无效的补充分析

- 2.1.28 只让 `copy` / `copyall` 在 `handleAction` 之后跳过 `stopInputAndCommitPinyin()`，但真机仍复现
  「选中文字后下滑复制，文字消失」。说明还有更早的环节在改写输入框。
- 模块的触摸 hook 挂在 `KeyboardView.onTouchEvent` 的 **before**。`ACTION_DOWN` 时原逻辑不消费事件，
  宿主完整收到 DOWN：`onTouchEvent` → `handleTouchEvent` → `nativeTouch(JIIIJJI)V`。
  `nativeTouch` 由 `libime_ui_android_platform.so` 的 JNI 表注册（函数 `0x3a724`，转发到内部 `0x4eea0`），
  宿主在 DOWN 阶段就会进入按键/输入处理。
- 「显示在输入框」模式下，输入框里的拼音就是宿主的预编辑文本。选中文字后按下配置了下滑动作的按键
  （如 26 键默认 `C → 全复制`），宿主处理 DOWN 时会改写预编辑/结束选区；模块直到 `ACTION_MOVE`
  超过阈值才把事件替换成 `ACTION_CANCEL`，此时文字和选区已经被改掉，CANCEL 只能取消按键，无法还原。
- 「显示在候选栏」模式下预编辑在候选栏而不是输入框里，DOWN 不会改写输入框文字，所以该模式不明显。
- 结论：必须让宿主**完全看不到**下滑手势的 DOWN，而不是事后再取消。

## 2. 实现（只改 Java 引导层 `classes.dex`）

- `Bridge.java:473` 新增 `public static boolean hasTextSelection()`：
  通过 `imeService()` 反射调用宿主 `ImeService.getCurrentInputConnection()`，再调用
  `InputConnection.getExtractedText(new ExtractedTextRequest(), 0)`；仅当 `extracted.text != null` 且
  `selectionStart >= 0 && selectionEnd >= 0 && selectionStart != selectionEnd` 时返回 `true`。
  只读查询，异常/不支持返回 `false`。宿主 `InputConnectionWrapper.getExtractedText` 只是转发，无副作用。
- `RuntimeBootstrap.installTouchHook()`（`RuntimeBootstrap.java:493`）：保存 `mOnTouchEvent = onTouch`；
  反射查找 `XposedBridge.invokeOriginalMethod(Member, Object, Object[])` 存入 `mInvokeOriginalMethod`，
  找不到时置 `null` 并记录 `invokeOriginalMethod unavailable`。
- `RuntimeBootstrap.shouldHoldForSelection(TouchState)`（`:664`）：以下条件全部成立才扣留 DOWN：
  1. `state.code != 0` 且不是数字板；
  2. `mInvokeOriginalMethod != null && mOnTouchEvent != null`（保证普通点按能补发）；
  3. `hasSwipeDownAction(state.code)` 为真；
  4. `Bridge.hasTextSelection()` 为真。
- `hasSwipeDownAction(int)`（`:676`）/ `swipeConfig(String)`（`:682`）：通过已缓存的 `mGetConfigValue`
  反射调用 `SwipeManager.getConfigValue`（失败回退 `Bridge.getConfig`），先查
  `swipe_custom_command_<code>`，再查 `<code>`，非空且非 `none` 即认为该键有下滑动作。
  默认 `67(C)=copyall`、`88(X)=cutall`、`86(V)=paste`、九键 `52/53/54` 由 `SwipeManager.loadConfigToMemory`
  首次初始化写入 `keyCache`，因此默认 C 键也会被正确识别。
- `onKeyboardTouch`（`:525`）状态机变化：
  - `ACTION_DOWN`：原有 `Bridge.currentKbdType()`、`KeyMap.lookup`、`Bridge.setCurrentKeycode`、
    `handleSwipe(0,…)`、`playDownEffects` 照旧；若 `shouldHoldForSelection` 为真，置 `state.held = true`、
    `state.heldDown = MotionEvent.obtain(event)`，并 `param.setResult(Boolean.TRUE)` **消费 DOWN**，宿主收不到。
  - `ACTION_POINTER_DOWN`：`multiTouch = true`；`consumed || held` 时消费。
  - `ACTION_MOVE`：已消费时消费；`held` 时所有未触发手势的 MOVE 也消费（不交给宿主）；`dy` 超阈值判定下滑后
    `state.consumed = true`、`direction = DIRECTION_DOWN`、`invokeHandleSwipe(2,…)`；`held` 时不再
    `replaceWithCancel`（宿主没有 DOWN 可取消），非 held 保持原逻辑。上滑符号分支同理。
  - `ACTION_UP`：`consumed` 时沿用原动作（下滑执行 `handleSwipe(1,…)`；上滑符号执行
    `stopInputAndCommitPinyin` + `commitText(symbol)`）。否则若 `wasHeld`：非多指则
    `replayHeldTap(view, heldDown, event)` 补发 `DOWN` + `UP`，回收副本，`param.setResult(TRUE)`；
    多指则直接丢弃。未 held 的普通路径完全不变。
  - `ACTION_CANCEL`：`held` 或 `consumed` 时消费；`reset()` 回收 `heldDown`。
  - `ACTION_POINTER_UP`：`held` 或 `consumed` 时消费。
- `replayHeldTap`（`:694`）：`MotionEvent.obtain` 复制缓存的 DOWN 与当前 UP，通过反射调用
  `XposedBridge.invokeOriginalMethod` 两次直接执行原始 `onTouchEvent`（绕过本 hook，不递归），最后 `recycle()`。
- `TouchState`（`:761`）新增 `boolean held`、`MotionEvent heldDown`；`reset()` 中 `recycle` 并置空。
- 2.1.28 的运行时补丁保留不变：`SwipeManager.smali:2258` 普通动作分支对复制跳过 stop、
  `CustomToolbar.smali:1228` 工具栏复制跳过 stop、`FunctionManager.smali:1102` `isCopyAction`（索引 1/2，
  兼容 `copy`/`copyall`/`复制`/`全复制`）。本次未重新生成两份运行时 dex。

## 3. 行为边界与风险

- 仅当「配置了下滑动作的按键」+「输入框存在非折叠选区」+「invokeOriginalMethod 可用」时才扣留 DOWN。
  无选区的普通打字不进入新路径，不增加延迟。
- 选区状态下按这些键若是普通点按：宿主在 UP 时才收到补发的 DOWN+UP；最终输入结果不变，
  但按键音/气泡/按下动画会延迟到抬手（短促点按可能看不到气泡）。
- 选区状态下多指触摸或系统 CANCEL：丢弃缓存事件，该次多指手势不会传给宿主（不会补发单指点按）。
- 降级：若运行时 `XposedBridge` 不提供 `invokeOriginalMethod`，`mInvokeOriginalMethod == null`，
  `shouldHoldForSelection` 恒为 `false`，退回 2.1.28 行为，不会吞掉点按；logcat 过滤 `DoubaoGesture`
  可见 `invokeOriginalMethod unavailable`。
- 若当前编辑器 `getExtractedText` 返回 `null`/不支持，`hasTextSelection()` 为 `false`，不扣留。
- 微信 `CopyAll` 的 `performContextMenuAction(SELECT_ALL/COPY)` 分支本次未改；若微信全复制仍异常，
  下一步可考虑把该分支改为只读 `copyAllViaRead`。

## 4. 主界面文案删除

- `SettingsActivity.java:63`：保留卡片标题 `精简版：3 个核心功能 + 配置备份`，删除其下的整段 body
  TextView（原「当前只保留：…」「已移除顶部声明、9 键下滑、增强侧栏、触摸特效、立体效果、动态模糊、
  界面微调、颜色覆盖和调试菜单。」「默认配置：26 键的 C / X / V 分别对应 全复制 / 全剪切 / 粘贴。
  其余按键动作、标签、上滑符号都可在设置中调整。」）。卡片不再有 `body` 变量与 `bodyLp`。
- 副标题更新为 2.1.29；其它卡片/按钮/更新检查不变。`SettingsActivityTest` 仍通过（只断言标题与按钮存在）。

## 5. 版本与产物

- 版本 `2.1.29`（`versionCode 20039`），签名证书不变（SHA-256
  `53e7b4c9a76b4fa767c8d1596aadab54b3d5d276ecf2e14596b98d105c25a7e8`，与 2.1.27/2.1.28 一致）。
- `dist/DoubaoGestureLSP-2.1.29.apk`：422,742 字节，SHA-256
  `783a3a375f47c7f51ea47c1a92a7d578877b191820781f7c0aab8cac6af28a0b`；`apksigner verify`（v2/v3）与
  `zipalign -c -v 4` 通过。
- `dist/DoubaoGestureLSP-2.1.29-unsigned.apk`：409,723 字节。
- `classes.dex`：124,712 字节，SHA-256 `07c9c45c5c86498501132a0784c53166aa685c6f4454ffda8deb0f0dcef401db`。
- `swipe.dex` / `swipe_1_5_10.dex`：392,908 字节，哈希与 2.1.28 相同（`4594f14e…b3fa0` / `b92bb554…212924`）。
- 单测 22/22 通过（BridgeTest 8、KeyMapTest 7、SettingsAugmentTest 2、UpdateCheckerTest 4、SettingsActivityTest 1）。
- 备份：`backups/DoubaoGestureLSP-2.1.29.apk`、`backups/DoubaoGestureLSP-2.1.29-source.zip`、
  `backups/SHA256SUMS-2.1.29.txt`；`backups/runtime-src-1.5.10/swipe/` 是当前 2.1.29 仍在使用的
  `swipe_1_5_10.dex` 对应的反编译源快照（原目录名 `runtime-src-1.5.10-2.1.28`，清理旧版本备份时已去掉版本号）。
  2.1.28 及更早的发布备份（APK、源码包、校验文件、旧文档副本）已按要求清理。

## 6. 真机回归重点

1. 2.1.29 覆盖安装后**强行停止豆包输入法并重新打开**（确保新 `classes.dex` 生效）。
2. 显示在输入框：输入拼音使输入框显示预编辑，全选/部分选中，下滑默认 C 键（全复制）或配置为复制的键：
   剪贴板内容正确，输入框文字与选区保留。
3. 微信（`com.tencent.mm`）中重复第 2 项。
4. 选区状态下普通点按 C / X / V（不滑动）：应正常输入对应字符，验证 UP 补发没有吞键；观察是否仅在抬手时输入。
5. 无选区时普通打字、退格、空格、长按、滑行输入、数字/符号切换应完全不受影响。
6. 候选栏模式复制/全复制、剪切/粘贴/全选/撤销/重做/打开应用/自定义指令/上滑符号回归。
7. 主界面：标题下只显示「精简版：3 个核心功能 + 配置备份」，不再出现说明段落。
8. 若仍失败：确认模块版本为 2.1.29；抓 `adb logcat -s DoubaoGesture` 查看是否有
   `invokeOriginalMethod unavailable`、`replay held tap`、`hasTextSelection` 等错误。
