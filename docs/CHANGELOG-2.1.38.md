# 2.1.38 更新说明

## 更新内容
1. **移除英文键盘单字母模式**
   - 彻底移除英文单字母模式的设置开关、触摸拦截、自定义按键反馈和联想抑制逻辑。
   - 英文键盘恢复官方原生输入与候选行为，不再出现候选残留、字母误进候选栏或按键触摸反馈失效的问题。
2. **数字键盘顶部符号栏默认关闭（竖屏 / 横屏均生效）**
   - 拦截 `KeyboardJni.notifyCandidateBarSymbolRecent`，默认强制走关闭分支，并同步调用 `onCandidateBarRecentSymbolClose()` 让底层状态一并关闭。
   - 「附加功能」中新增「数字键盘顶部符号栏」开关，默认关闭；如需恢复显示可手动打开。

## 验证
- 单元测试、`assembleRelease`、`zipalign`、`apksigner verify`（v2/v3）全部通过。
- 签名证书指纹保持 `53e7b4c9a76b4fa767c8d1596aadab54b3d5d276ecf2e14596b98d105c25a7e8`，可直接覆盖安装。
