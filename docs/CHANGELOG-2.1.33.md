# 2.1.33 更新说明

## 修复内容
1. **常用语自动关闭、常用语点击置顶无效**
   - 原实现 hook 的 `commonphrase.g0#onClick` 在官方 1.5.11 中并非点击监听（而是 `Runnable`），且该 hook 未接入模块运行时；现改为直接 hook 1.5.11 真实的词条正文点击回调 `fragment.settings.m0#onClick`（分支 `a=1`）。
   - 常用语自动关闭：仅在普通正文点击上屏（排除多选、行展开、侧滑态）时触发，走宿主官方 `InputViewRoot.N0(false, 0, false, cb)` 关闭共用容器，并附带 `DoCommit(..., "common_phrase")` 兜底。
   - 常用语点击置顶：修复了 `currentOwner` 引用已删除类 `commonphrase.f$b` 的问题（改用官方 `h4.l.e()` / 官方移动管线自动解析 owner），以及 `moveCommonPhraseRecord` 前后邻居参数传反的问题；现优先调用宿主官方 `CommonPhraseView.j(q1)` 移动管线，自动完成引擎移动、持久化与列表刷新。
2. **英文键盘单字母模式显示异常、无回弹、候选栏出现单词候选**
   - 根因：2.1.32 在 `ACTION_DOWN` 直接吞掉事件，导致宿主 `KeyboardView` 从未收到按下，按压灰态与按键提示气泡无法正常收尾（截图中 `d` 键灰态残留、`j` 键气泡卡住叠印）；同时键位映射偶尔未命中使事件漏给原生组词引擎，产生 `Jackie` 等候选。
   - 新实现：`DOWN` 与未触发滑动的 `MOVE` 全程放行给原生，保留原生按压、音效、震动和气泡反馈；`UP` 时先向原生发送配对的 `ACTION_CANCEL` 干净收尾，再通过宿主官方 `KeyboardJni.DoCommit(..., "english_direct_input")` 通道直出单个字母，清理预编辑与候选联想。
   - 键码定位增加原生 `hostPinyinKeyAt(x, y)` 兜底，避免 Java 绘制矩形缓存未命中导致漏判。

## 验证
- `testDebugUnitTest` 单元测试全部通过（新增单字母大小写转换用例）。
- `assembleRelease`、`zipalign`、`apksigner verify`（v2/v3）通过，签名证书指纹与 2.1.32 一致，可直接覆盖安装。
