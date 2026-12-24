# 2.1.37 更新说明

## 修复内容
1. **英文键盘单字母模式连续按键不再触发联想候选**
   - 2.1.36 已做到字母不再进入原生 `nativeTouch`（组词候选不再由按键输入产生），但仍出现候选的原因是**光标移动联想**：
     - 每次字母通过底层 `InputConnection.commitText` 直接上屏后，文本框光标右移，系统回调 `ImeService.onUpdateSelection`。
     - 由于绕过了宿主的 `InputConnectionWrapper`，宿主的 `SelectionTracker` 没把它记为内部上屏，当成了外部文本变化/光标移动。
     - 随即触发两条联想链：Java 层 `SuperAssociationView.a()`（超级联想词）以及 35ms 延时任务 `KeyboardJni$1` → `KeyboardJni.onSelectionUpdated(need_association=true)`（原生光标上下文联想），最终把联想词推到候选栏。
   - 本次针对性拦截（仅在英文单字母开关开启、且距离上次单字母上屏 ≤ 500ms 的保护窗口内生效）：
     - 字母上屏直接取 `InputConnectionWrapper` 内部的原始 `InputConnection`（字段 `a`）执行 `commitText`，绕过包装器的 `COMMIT` 超级联想通知和 `SelectionTracker` 干扰。
     - Hook `SuperAssociationView.a()` 和 `InputView.D(...)`：保护窗口内直接拦截超级联想请求并清空待处理任务。
     - Hook `KeyboardJni.onSelectionUpdated(...)`：保护窗口内将 `SelectionUpdatedParams.need_association` 置为 `false`、清空 `nbest`，保留光标/上下文同步，但不让原生引擎拉取联想。
     - Hook `KeyboardJni.doAssociations(String)` 兜底拦截直接联想调用。
     - 单字母上屏期间通过 `KeyboardJni.setAssociationEnabled(false)` 临时关闭原生联想开关；停止敲击 600ms、点击键盘任意其他键时立即恢复为 `true`，不影响正常拼音/英文输入时的联想功能。

## 验证
- 单元测试、`assembleRelease`、`zipalign`、`apksigner verify`（v2/v3）全部通过。
- 签名证书指纹保持 `53e7b4c9a76b4fa767c8d1596aadab54b3d5d276ecf2e14596b98d105c25a7e8`，可直接覆盖安装。
