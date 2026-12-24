# 2.1.36 更新说明

## 修复内容
1. **英文键盘单字母模式改为彻底隔离原生组词输入**
   - 前版失败根因：单字母模式在 `ACTION_DOWN` 时仍把真实字母坐标送进 `handleTouchEvent` / `nativeTouch`。豆包 C++ 引擎在收到按下事件的那一刻就把字母写进内部英文组词缓冲；随后的 `ACTION_CANCEL` 只释放触摸指针追踪，不能清除已入缓冲的字母，因此引擎持续重算并推送 `ddj -> DJ / DDR / DDP` 等候选。
   - 新方案（输入源头隔离）：
     - 英文 26 键单字母模式下，字母键的 `DOWN / MOVE / UP` **完全不调用** `handleTouchEvent` / `nativeTouch`，原生英文组词引擎根本收不到字母输入，不会再产生英文组词候选或异步组词回调堆积。
     - 在 `handleTouchEvent(MotionEvent, int)` 和 `replayHostPinyinTouch` 入口增加兜底拦截，阻断宿主延迟点击队列（`v7.a`）绕过 `onTouchEvent` 补发字母触摸。
     - 每次按下清理宿主残留的 `mDeferredKey` / `clearDeferredTouch`，避免前一次未消费触摸延迟重放成字母。
     - 字母上屏直接用缓存好的 `InputConnection.commitText` 提交单个字符，去掉每次击键后的策略清理调用和 120ms 延时二次清理任务。
2. **单字母模式按压视觉反馈与按键音效/震动独立实现**
   - 因为原生不再收到按下事件，模块在 `KeyboardView.onDraw` 之后自行绘制完整按键区域的半透明圆角按压高亮（按下立即显示，快速点按松手后保留 90ms 回弹闪烁），并保留原有的辉光、果冻等触摸特效。
   - 音效与震动改用宿主官方 `KeyboardJni.PlayKeyClick(KeySound.KEYBOARD, KeyVibrate.STANDARD)`（与宿主普通字母键一致的参数），同时保留 Haptic 兜底。
   - 新增 `KeyMap.cellRectAt` 单测验证按键区域计算。

## 验证
- 单元测试、`assembleRelease`、`zipalign`、`apksigner verify`（v2/v3）全部通过。
- 签名证书指纹保持 `53e7b4c9a76b4fa767c8d1596aadab54b3d5d276ecf2e14596b98d105c25a7e8`，可直接覆盖安装。
