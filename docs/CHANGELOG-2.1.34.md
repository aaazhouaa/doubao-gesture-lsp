# 2.1.34 更新说明

## 功能移除
1. **删除“常用语点击置顶”功能**
   - 删除附加功能页中的“常用语点击置顶”开关。
   - 移除 `RuntimeBootstrap` 与旧 `LSHook` / `Resolved` 中全部常用语置顶 hook 调用，以及 `ThemeManager.moveCommonPhraseToTop` 等专用辅助方法。
   - 保留“常用语自动关闭”（保留普通正文点击关面板与 `DoCommit(common_phrase)` 双通道）。

## 问题修复
1. **英文键盘单字母模式快速连击仍有字母进入候选栏**
   - 根因：官方 1.5.11 的 `KeyboardView.handleTouchEvent(MotionEvent)` 会在候选栏繁忙时通过 `v7.a` 把快速点击的 `(DOWN, UP)` 暂存进队列（`h` / `g`），稍后调用 `replayHostPinyinTouch()` 绕过 `onTouchEvent` 直接送进 `nativeTouch`，把整串字母打进英文组词引擎，造成候选栏出现字母/单词，同时挤掉原生按压反馈。
   - 新实现：
     - 单字母按键的 `DOWN` / `MOVE` 绕过 `v7.a` 延迟队列，直接调用私有 `handleTouchEvent(MotionEvent, 0)` 并同步 `ImeService.b0` 状态，原生按压高亮、气泡、音效震动与回弹即时响应。
     - `UP` 吞掉原事件，直接向底层派发配对的 `ACTION_CANCEL` 收尾按压态与气泡（不触发原生字母提交），再通过宿主 `KeyboardJni.DoCommit(..., "english_direct_input")` 直出单字母；提交前先 `finishComposingText()`。
     - Hook `replayHostPinyinTouch(MotionEvent, int)`，在英文键盘单字母模式下拦截任何残留的延迟字母重放，彻底杜绝字母落入组词引擎。

## 设置界面调整
1. **顶部新增测试输入框**
   - 在 4 个功能栏上方的圈选位置新增白色卡片“测试输入框”，点击即可在当前页唤起键盘测试下滑和英文单字母，无需离开设置页。
2. **4 个功能栏位置与间距**
   - 去掉原先插在 4 个功能栏与“备份与恢复”之间的 `weight=1` 弹性占位（该占位会把下方卡片推到屏幕底部、中间留出一大块空白）。
   - 4 个功能栏整体向中间下移（首个功能栏顶部间距加大到 40dp，末个与备份区间距 28dp），保持收窄居中边距。
3. 同步修正“检测更新”卡片显示的当前版本号为 `v2.1.34`。

## 验证
- `testDebugUnitTest` 单元测试全部通过。
- `assembleRelease`、`zipalign`、`apksigner verify`（v2/v3）通过。
- 签名证书 SHA-256 指纹保持 `53e7b4c9a76b4fa767c8d1596aadab54b3d5d276ecf2e14596b98d105c25a7e8`，可直接覆盖安装。
