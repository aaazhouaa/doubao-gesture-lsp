# 2.1.29 变更记录：选中文字后下滑复制不再让文字消失（触摸层保护）+ 主界面文案精简

版本 `2.1.29`（`versionCode 20039`），签名证书不变，可直接覆盖 2.1.28 / 2.1.27 安装。

## 修复：复制/全复制仍导致选中文字消失

- 2.1.28 只去掉了复制动作之后的 `stopInputAndCommitPinyin()`，实测仍会消失。进一步分析确认：
  宿主在 `ACTION_DOWN` 阶段就会处理被按下的按键并改写输入框里的预编辑（「显示在输入框」模式下拼音就是
  输入框内的 composing 文本）；模块等到 `ACTION_MOVE` 超过阈值才把事件替换成 `ACTION_CANCEL`，此时选区
  和预编辑已经被宿主改掉。
- 2.1.29 在触摸层增加保护：当按下的是**配置了下滑动作的按键**，且当前输入框存在**非折叠选区**
  （`selectionStart != selectionEnd`）时，模块扣留 `ACTION_DOWN`，不再把它交给宿主；后续 `MOVE` 同样不交给宿主。
  - 若手势判定为下滑：宿主全程收不到任何事件，随后模块执行复制/全复制（只读）并保留选区与文字。
  - 若只是普通点按：抬手时通过 `XposedBridge.invokeOriginalMethod` 把缓存的 `DOWN` 与 `UP` 补发给宿主，
    按键输入照常生效（仅这一次按键的宿主反馈延迟到抬手）。
  - 多指触摸或系统取消：丢弃缓存事件，不补发。
- 保留 2.1.28 的修复：`copy` / `copyall`（含中文显示名「复制」「全复制」）在 `SwipeManager.handleSwipe`
  与 `CustomToolbar.handleButton` 中跳过 `stopInputAndCommitPinyin()`；其它动作不变。
- 未改动两份运行时 dex，哈希与 2.1.28 相同（见下表）；本次改的是 Java 引导层 `classes.dex`。

| 运行时 | 大小 | SHA-256 |
| --- | --- | --- |
| `swipe.dex`（1.5.11） | 392,908 字节 | `4594f14ec8dfb63167048e899e90ed89f066be0d2dd359fde07b00bf719b3fa0` |
| `swipe_1_5_10.dex`（1.5.10） | 392,908 字节 | `b92bb5540735bb8075790187957c1371992b1368d4dc66756275d83ccc212924` |

## 界面：主界面删除说明文字

- `SettingsActivity` 的「精简版：3 个核心功能 + 配置备份」卡片下原有整段说明文字
  （「当前只保留：…」「已移除顶部声明、9 键下滑、增强侧栏、触摸特效、立体效果、动态模糊、界面微调、
  颜色覆盖和调试菜单。」「默认配置：26 键的 C / X / V 分别对应 全复制 / 全剪切 / 粘贴。其余按键动作、
  标签、上滑符号都可在设置中调整。」）已整段删除，只保留卡片标题。
- 主界面其它区域（标题、副标题、打开设置按钮、使用前确认卡片、底部提示、更新检查）不变。

## 兼容与维护

- 根因补充分析、实现细节、降级路径与回归清单见 `docs/MAINTENANCE-2.1.29.md`。

## 验证

- `testDebugUnitTest`（22/22）、`assembleRelease`、zipalign、`apksigner verify`（v2/v3）通过；
  签名证书与 2.1.27 / 2.1.28 一致。
- 反编译 2.1.29 的 `classes.dex` 核对：`SettingsActivity` 已不含上述说明文字；`RuntimeBootstrap` 包含
  `shouldHoldForSelection` / `hasSwipeDownAction` / `replayHeldTap` / `invokeOriginalMethod`；
  `Bridge` 包含 `hasTextSelection` 且调用 `getExtractedText`。
- 发布产物 `dist/DoubaoGestureLSP-2.1.29.apk`：422,742 字节，SHA-256
  `783a3a375f47c7f51ea47c1a92a7d578877b191820781f7c0aab8cac6af28a0b`。
- 当前构建环境没有可用 Android 设备，未进行真机端到端测试；真机回归项见维护文档。
