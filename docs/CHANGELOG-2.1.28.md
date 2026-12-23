# 2.1.28 变更记录：「显示在输入框」模式下复制/全复制不再让选中文字消失

版本 `2.1.28`（`versionCode 20038`），签名证书不变，可直接覆盖安装。

## 修复

- 修复开启豆包输入法「布局与显示 → 输入拼音显示 → 显示在输入框」后，在输入框选中文字，
  再在键盘上下滑触发「复制」或「全复制」时，选中的文字（连同选区）消失的问题。
- 下滑执行「复制」「全复制」时不再调用 `KeyboardJni.stopInputAndCommitPinyin()`。
  该调用会结束/清理宿主当前的拼音预编辑状态；「显示在输入框」模式下预编辑文本就是输入框里的拼音，
  因此它会在复制完成后改写输入框内容并清掉选区。
- 其它下滑动作（剪切、全剪切、粘贴、全粘贴、全选、选前/选后、段前/段后、撤销/重做、滑移/滑选、
  剪贴板、常用语、输入法切换、侧栏、设置、打开应用、自定义指令）保持原有行为，仍按原逻辑调用
  `stopInputAndCommitPinyin()`。
- 同时修复侧边栏工具栏按钮 `CustomToolbar.handleButton` 的同一问题：工具栏的「复制」「全复制」
  按钮也走同一套 `handleAction` + `stopInputAndCommitPinyin` 收尾逻辑。
- 动作匹配兼容英文动作名 `copy` / `copyall` 与旧配置里的中文显示名 `复制` / `全复制`。

## 双运行时

两份运行时都已重新生成并包含本次修复：

| 运行时 | 对应输入法 | 大小 | SHA-256 |
| --- | --- | --- | --- |
| `swipe.dex` | 豆包输入法 1.5.11 | 392,908 字节 | `4594F14EC8DFB63167048E899E90ED89F066BE0D2DD359FDE07B00BF719B3FA0` |
| `swipe_1_5_10.dex` | 豆包输入法 1.5.10 | 392,908 字节 | `B92BB5540735BB8075790187957C1371992B1368D4DC66756275D83CCC212924` |

Java 引导层未改逻辑，只更新版本号与文案。

## 兼容与维护

- 根因链路、改动位置、旧版 dex 的处理方式与真机回归步骤见 `docs/MAINTENANCE-2.1.28.md`。
- 2.1.27 及更早版本的说明仍适用于未涉及的部分。

## 验证

- `testDebugUnitTest`（22/22）、`assembleRelease`、zipalign、`apksigner verify`（v2/v3）通过。
- 发布产物 `dist/DoubaoGestureLSP-2.1.28.apk`：422,742 字节，SHA-256
  `37c4e6494b2f52be607344b22f478f16fcd6c7d4def403f1aeb84b1fb846848d`；签名证书与 2.1.27 一致。
- 反编译两份产物逐一核对 `FunctionManager.isCopyAction`、`SwipeManager.handleSwipe`、
  `CustomToolbar.handleButton` 的分支方向。
- 当前构建环境没有可用 Android 设备，未进行真机端到端测试；真机回归项见维护文档。
