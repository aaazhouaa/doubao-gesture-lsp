# 2.1.32 变更记录：修复剪贴板置顶/英文单字母/滑移滑选，移除三个附加功能

版本 `2.1.32`（`versionCode 20042`），签名证书不变（SHA-256 `53e7b4c9…5a7e8`），可直接覆盖 2.1.31 及更早版本安装。

## 修复

1. **剪贴板点击置顶无效**
   - 根因：`Bridge`/`HookPolicy` 只放行 `KV.drawText`，供体 `LSHook` 的点击置顶链路未生效，且重插后记录 id 变化、刷新匹配方式不可靠。
   - 修复：在 `RuntimeBootstrap` 直接 hook 官方 `ClipboardHistory.e0.onClick`，开关开启时调用 `ThemeManager.moveClipboardToTop`；执行删除旧条目+重插文本，失败时回滚恢复，随后从引擎重载列表页。
2. **英文键盘单字母模式无效**
   - 根因：原先仅把开关保存进 `Bridge.englishSingleCharMode`（以及供体私有 native 层，官方无此 `libdbi.so`），没有任何代码消费它。
   - 修复：在 `RuntimeBootstrap` 触摸状态机中识别英文 26 键板（`kbdType == 2` 或 `IsEnglishKeyboard()`）的字母键，吞掉交给宿主单词联想引擎的触摸事件，抬手直接通过当前 `InputConnection` 提交单个字母（按 `KeyMap` 记录的键帽大小写决定大小写），并先调用 `finishComposingText` 避免残留预编辑。已配置的下拉动作/上滑符号仍优先保留。
3. **下滑手势滑移/滑选无效**
   - 根因：滑移（`movecursor`）/滑选（`moveselect`）原来只在抬手时弹出一个覆盖键盘区域的悬浮层，用户仍需再次触摸才能滑动，且 `MoveSelectOverlay` 按键事件构造与 Shift 保持逻辑有问题。
   - 修复：按下配置了「滑移」或「滑选」的按键后，手指不抬起直接拖动即可连续移动光标/扩展选区（步进阈值沿用「滑选(移)阈值(上下/左右)」，带步进节流）；抬手或取消时移除悬浮层并释放 Shift 状态；普通点按该键仍走原 `FunctionManager` 悬浮层逻辑。

## 删除的功能

- 删除「跨设备剪贴板写入历史」开关及 `LSHook` 中 `remote_clipboard.to_history` 的 hook 与处理代码。
- 删除「自动拆词上限」输入项及 `word_seg.data_submit` 截断 hook（拆词不再按 5000 字截断）。
- 删除「剪贴板数量上限」输入项及 `clipboard_count_limit` 配置读写、`Bridge`/`NativeManager` 中相关状态接口。

## 验证

- `testDebugUnitTest` 全部通过（含新增键帽大小写跟踪用例）。
- `assembleRelease`、`zipalign -c`、`apksigner verify`（v2/v3）通过。
- 字节扫描核对：产物中不再包含 `word_seg_limit`、`clipboard_count_limit`、`remote_clipboard_to_history` 及三个已删功能的中文文案。
