# 2.1.35 更新说明

## 修复内容
1. **英文键盘单字母模式快速敲击仍出候选、手感卡顿**
   - 根因 1（候选残留）：截图中的 `jdjdj` 由模块提交到文本框，而 `CANCEL` 只释放了 native 触摸指针状态，无法撤回 `ACTION_DOWN` 时已经送进 native 组词缓冲的字母，引擎继续用残留的 `ddj` 计算并刷出 `DJ / DDR` 候选，同时异步组词回调排队堆积。
   - 根因 2（卡顿）：原实现每次抬起都调用宿主超重的 `KeyboardJni.DoCommit`（几万个字节码的拦截器链、会话锁与联想同步管线），且 `MOVE` 中每次都通过反射调子类加载器的 `SwipeManager.getConfigValue`，造成滑动掉帧。
   - 新方案：
     - 抬起或单字母转下滑/上滑符号时，向底层发配对的 `CANCEL` 后，立即调用官方预编辑策略 `u7.a.q("", true)`（`finishInput(clearContent=true)`）清空内存中的英文组词串，再调用 `KeyboardJni.resetInternalEditorState()` 递增 `preeditRevision`，使后台尚未返回的异步组词任务全部失效。
     - 提交字母改用缓存好的 `InputConnection.commitText` 轻量直出（先 `finishComposingText`），不再走重型 `DoCommit` 管线；提交后延迟 120ms 再做一次幂等清组词兜底。
     - `MOVE` 中的配置读取全部走本地内存缓存 `Bridge.getConfig`，去掉每帧反射。

2. **“备份与恢复”和“检测更新”恢复贴在底部**
   - 上一版误删了 4 个功能栏之后的弹性占位（`weight=1` spacer），导致底部两张卡片被顶上移。
   - 现已恢复弹性占位放在 4 个功能栏下方：顶部测试输入框、往中间下移的 4 个功能栏、以及紧贴屏幕底部的“备份与恢复 / 检测更新”。
   - 检测更新卡片当前版本号同步为 `v2.1.35`。

## 验证
- 单元测试、`assembleRelease`、`zipalign`、`apksigner verify`（v2/v3）全部通过。
- 签名证书指纹保持 `53e7b4c9a76b4fa767c8d1596aadab54b3d5d276ecf2e14596b98d105c25a7e8`，可直接覆盖安装。
