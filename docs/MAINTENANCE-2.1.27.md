# 豆包下滑手势 2.1.27 维护要点

## 备份范围

- 发布版本为 `2.1.27`（`versionCode 20037`），由本地 `2.1.26-hotfix` 整理而来。
- 包含两项改动：切换数字键盘后的上滑标签显示修复、快速连续输入的触摸热路径优化。
- 只改了 Java 引导层 `Bridge.java`、`RuntimeBootstrap.java`。`runtime-src/`、
  `swipe.dex`、`swipe_1_5_10.dex` 和 native 库均未修改，不需要重新汇编 dex。
- 原始 `2.1.26` 的维护手册仍适用，尤其是双 dex 版本选择、宿主锚点和发布安全清单。

## 1. 数字键盘往返后上滑标签变回默认符号

### 现象与根因

- 用户已设置 `swipe_symbol_<key>` / `swipe_symbol_display_<key>` 后，英文键盘标签正常。
- 点击 `123` 再返回英文键盘，字母上方角标恢复为宿主默认符号；实际上滑仍提交用户配置符号。
- `Bridge.currentKbdType()` 的原生板型缓存有效期为 150 ms。切板首帧可能沿用旧板型，
  旧板型不受支持时 `captureDraw()` 在 `replaceSwipeSymbol()` 前返回，宿主默认角标就留在屏幕上。
- 触摸路径会重新读取板型，因此只有显示错误，提交内容不错误。

### 修复点

- `Bridge.java:409`：`invalidateKbdType()` 同时清空 `kbdTypeCache` 和 `kbdTypeAt`。
- `RuntimeBootstrap.java:342`：`captureDraw()` 遇到“键尺寸的主键候选文字”不属于缓存板型时，
  调用 `Bridge.refreshKbdType()` 自愈，再用新板型记录键位、改写角标。
- 自愈限定为小写字母、数字和九键字母组；数字板自己的数字主键不误判成切板。
  相关辅助函数：`isKeySized()`、`plausibleMainCaption()`、`boardOwnsCaption()`。
- `RuntimeBootstrap.java:576`：仅 `state.code == 0` 的未映射键在 UP/CANCEL 后使缓存失效。
  已映射字母键不切板，不再清除缓存；这是下面的性能优化边界，不能退回“每次触摸都清空”。

### 回归重点

1. 给 `S` 配置上滑符号 `@`、显示标签 `@`，确认英文键盘标签正确。
2. `英文 → 123 → 英文`，确认标签仍为 `@`，上滑仍提交 `@`。
3. 再测九键、下滑动作、上滑带独立显示标签的按键，防止主键角标被误替换。
4. 快速连续输入期间确认候选更新、上滑/下滑和切板都正常。

## 2. 快速连续输入候选栏略有延迟

- 本模块没有人为 sleep 或候选刷新延时，候选计算本身仍由豆包输入法负责。
- 原实现每次 `ACTION_DOWN` 都强制反射进入 `KeyboardJni.getCurrentKbdType()`，普通字母
  `ACTION_UP` 又清空缓存，导致下一次点按无法复用刚完成重绘时的板型。
- `RuntimeBootstrap.java:522` 起：每次触摸只计算一次整数坐标；DOWN 改用
  `Bridge.currentKbdType()`，普通字母复用 150 ms 缓存，切板键、数字板和首帧自愈逻辑保持完整。
- 未改变 `KeyMap.lookup`、阈值、手势消费、`handleSwipe` 调用和候选引擎，不应把它描述为
  “优化了豆包候选算法”。没有真机耗时数据时，不承诺具体减少多少毫秒。
- `Bridge.install()` 中通用 donor 回调的 `invokeBefore()` 仍会逐次查找 Method、构造 Decision、
  反射读字段，但当前键盘主进程没有注册整套 donor hook graph；不要为了这次问题贸然重写
  该通用兼容层，未来若启用新 hook 再单独基准测试。

## 3. 后续修改的安全边界

- 不要在普通字母 UP 无条件恢复 `Bridge.invalidateKbdType()`，否则缓存优化失效。
- 不要为了性能删除数字板、未映射键的刷新，或删除 `captureDraw()` 的板型自愈；否则会重现标签问题。
- 不要把 `plausibleMainCaption()` 放宽到任意字符串，避免工具栏、候选文字触发原生板型查询。
- `KeyMap` 键位仍来自 `drawText` 主键矩形。若宿主更换绘制流程，先修键位捕获，不要在触摸里增加猜测。
- 候选延迟若仍明显，应先与“停用模块、重启输入法”的基线对比，再用真机 trace 定位；
  不要继续盲目删手势状态机步骤。

## 4. 构建与验证

- 本次 `runtime-src` 未改动，构建只需：

  ```powershell
  powershell -NoProfile -ExecutionPolicy Bypass -File tools\sign-release.ps1
  ```

- 该脚本会执行 `testDebugUnitTest`、`assembleRelease`、zipalign、签名、`apksigner verify` 并输出 SHA-256。
- 中文路径会镜像到 `D:\DSH-gongzuo\DoubaoGestureLSP` 构建，再把签名产物复制回 `dist/`。
- 本次构建及单测通过；当前无可用 Android 设备，以上真机回归项需要安装后验证。
- 若未来改了 `runtime-src`，先执行 `tools\build-dex.ps1`，并按 `MAINTENANCE-2.1.26.md`
  同步处理 1.5.10 的旧 dex；不能只更新 `swipe.dex`。

## 5. 备份与恢复

- `DoubaoGestureLSP-2.1.27.apk`：本次正式发布签名产物。
- `DoubaoGestureLSP-2.1.27-source.zip`：干净源码，含本说明；排除 `keystore/`、
  `local.properties`、`dist/`、构建缓存、日志及 IDE 文件。
- `SHA256SUMS-2.1.27.txt`：本版校验文件，不覆盖旧版校验文件。
- 恢复时解压源码包，在原工作目录保留现有 `keystore/`，补齐本机 `local.properties` 后构建。
  签名密钥不进源码包，也不能随源码公开。
