# 豆包下滑手势 2.1.28 维护要点

## 1. 问题

- 复现：豆包输入法「布局与显示 → 输入拼音显示」选「显示在输入框」后，输入拼音（输入框内显示
  `dou bao shu ru fa` 这类预编辑拼音），在输入框中选中一段文字，再在键盘上下滑触发配置为
  「复制」或「全复制」的按键。
- 现象：复制动作完成后，选中的文字/选区消失。仅在「显示在输入框」模式出现；「显示在候选栏」正常。

## 2. 根因链路（官方豆包输入法 1.5.11）

1. 设置写入：`KbdLayoutFragment` → `KeyboardLayoutSelectView` 回调 `f2` → `KeyboardJni.updateSettingsValue("pinyin_location_style", index)`；
   「显示在输入框」对应索引 `1`。宿主 `com.bytedance.android.input.common.g.g()` 以
   `pinyin_location_style == 1 && KeyboardJni.isSupportPinyinInEditor() && !f` 判定是否启用该模式。
2. 模块触摸：`RuntimeBootstrap.onKeyboardTouch` 的 `ACTION_UP` 调用 `SwipeManager.handleSwipe(1, x, y)`。
3. 修复前 `handleSwipe` 的普通动作分支：`FunctionManager.handleAction(action)` →
   `executeAction(1/2)` → `Copy()` / `CopyAll()`，随后**无条件**调用
   `SwipeManager.keyboardJniStopInputAndCommitPinyin()` → `KeyboardJni.stopInputAndCommitPinyin()`。
4. `Copy()` 与 `CopyAll()` 本身对输入框只读：
   - `Copy()`：`beginBatchEdit` → `getExtractedText` 取 `selectionStart..selectionEnd` → `setPrimaryClip` → `endBatchEdit`。
   - `CopyAll()` 非微信：`copyAllViaRead` → `readAllText` 读整段文本 → `setPrimaryClip`。
   - `CopyAll()` 微信（`preferAppClipboard`）：`performContextMenuAction(SELECT_ALL)` → `performContextMenuAction(COPY)`
     → `setAssociationEnabled(false)` → `setSelection(原选区)` → `setAssociationEnabled(true)`。
   到这一步选区和文字都还在。
5. 收尾的 `stopInputAndCommitPinyin` 是 native 方法，实现在官方 `libkeyboard.so`：
   - JNI 表项 `stopInputAndCommitPinyin ()V` → `_Z28Jni_StopInputAndCommitPinyinP7_JNIEnvP8_jobject`（`0x9a1c0c`）。
   - 逻辑：取 `InputModel::GetInstance()->GetInputMode()`；等于 `2`（`key_eng`，见 `InputModel::getInputModeName`
     的 switch 表：`0 key_26`、`1 key_9`、`2 key_eng`、`3 动态`、`4 handwrite`、`5 stroke`、`6 wubi_86`）时直接返回；
     否则 `InputModel::Clear(true, true, nullptr)`（`0x76280` 尾跳 → `InputModel::Impl::Clear`，`0x7741e0`）。
   - `Impl::Clear` 依次走 `PrepareClear`、lambda、`ApplyClearPreedit`、`FinishClear`（`SetInputStatus`）。
     `ApplyClearPreedit` 明确引用 `input::InputBoxScreenModel::ApplyPreedit`，是宿主清理/改写预编辑的路径。
6. 「显示在候选栏」时预编辑只存在于键盘候选栏，`Clear` 不影响输入框里已上屏的文字和选区；
   「显示在输入框」时输入框里的拼音**就是**预编辑文本，`Clear` 会让宿主提交或清除这段预编辑，
   选区随之失效，用户看到的就是「选中的文字消失」。复制本身已经完成，剪贴板内容通常是对的。

原 donor 在每个下滑动作后都调用 `stopInputAndCommitPinyin` 是旧输入法时代的收尾；复制是只读动作，
不应结束输入会话。

## 3. 修复点

- `runtime-src/swipe/FunctionManager.smali:1102` 新增 `public static isCopyAction(Ljava/lang/String;)Z`：
  `null` 返回 `false`；否则调用 `getActionIndex(p0)`，返回值为 `1` 或 `2` 时为 `true`。
  `getActionIndex` 先查 `DISPLAY_NAMES` 再查 `ACTION_MAP`，所以 `copy` / `copyall` 与旧配置里的
  中文显示名 `复制` / `全复制` 都命中；其它动作、未知字符串、`none`/`无` 都不命中。
- `runtime-src/swipe/SwipeManager.smali:2258` 起，`handleSwipe` 的普通动作分支：
  `handleAction(p0)` 之后计算 `isCopyAction(p0)`，为 `true` 时跳过 `keyboardJniStopInputAndCommitPinyin()`；
  非复制动作仍按原逻辑调用。`openapp` 分支（`:2251`）与自定义指令分支（`:2276`）未改动。
- `runtime-src/swipe/CustomToolbar.smali:1228` `handleButton`：`.locals 1` 改为 `.locals 2`，入口
  `move-object v1, p0` 保存原始动作；`:goto_0` 处 `isCopyAction(v1)` 为 `true` 时直接 `return-void`
  跳过 `getKeyboardJni()` / `stopInputAndCommitPinyin()`。`cmd:` 自定义指令分支的 `v1` 是原始串
  （含 `cmd:` 前缀），不会命中，行为与之前一致。`:cond_2` 仍是各分支的返回汇合点。
- 未改动：`FunctionManager.Copy()` / `CopyAll()` 本体、`Bridge.stopInputAndCommitPinyin()`、
  `RuntimeBootstrap` 的上滑符号路径（先 `stopInputAndCommitPinyin` 再 `commitText(symbol)` 仍然保留）、
  任何 Java 钩子逻辑（本次只改版本号与文案）。

## 4. 双运行时与重建

| 运行时 | 对应输入法 | 大小 | SHA-256 |
| --- | --- | --- | --- |
| `swipe.dex` | 1.5.11 | 392,908 字节 | `4594F14EC8DFB63167048E899E90ED89F066BE0D2DD359FDE07B00BF719B3FA0` |
| `swipe_1_5_10.dex` | 1.5.10 | 392,908 字节 | `B92BB5540735BB8075790187957C1371992B1368D4DC66756275D83CCC212924` |

- `swipe.dex`：直接改 `runtime-src/swipe/` 后执行 `tools\build-dex.ps1` 重汇编（smali 3.0.10）。
- `swipe_1_5_10.dex`：1.5.10 旧 runtime 没有独立的源目录。本次用 baksmali 3.0.10 反编译 2.1.27 的
  `swipe_1_5_10.dex`，在反编译产物上做等价修改后再用 smali assemble 回汇编：
  - `SwipeManager.smali`：`:cond_95` 分支同样插入 `isCopyAction(p0)` 判断并跳过 `stopInputAndCommitPinyin`
    （该方法为 `.registers 6`，`v1` 可作临时寄存器）。
  - `CustomToolbar.smali`：`.registers 2` 改为 `.registers 3`（多出的 `v1` 保存原始 `p0`），`:goto_1f` 后
    同样按 `isCopyAction(v1)` 跳过 stop。
  - `FunctionManager.smali`：文件末尾追加同一个 `isCopyAction` 方法。
  - 反编译后核对：类数仍为 286，重新反编译的新 dex 与修改后的源逐文件比较只有上述 3 个文件不同。
  - 修改后的旧版反编译源快照保存在 `backups\runtime-src-1.5.10\swipe\`（项目外备份目录，不参与构建；
    原目录名为 `runtime-src-1.5.10-2.1.28`，清理旧版本备份时已重命名）。
- baksmali 主类 `com.android.tools.smali.baksmali.Main` 位于 gradle 缓存的
  `com.android.tools.smali:smali-baksmali:3.0.10`，`build-dex.ps1` 的 runner 只拉取 `smali` 主包；
  需要把它加入 classpath（本次使用 `%TEMP%\doubao-smali-runner` 的 `printCp` 结果加 baksmali jar）。
- 不要只更新 `swipe.dex` 而忘了 `swipe_1_5_10.dex`。

发布构建：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools\build-dex.ps1   # 仅当改了 runtime-src
powershell -NoProfile -ExecutionPolicy Bypass -File tools\sign-release.ps1
```

`sign-release.ps1` 检测到中文路径时会 robocopy 镜像到 `D:\DSH-gongzuo\DoubaoGestureLSP` 后构建，
再把 `dist\DoubaoGestureLSP-2.1.28*` 复制回项目的 `dist/`。

## 5. 回归重点

1. 1.5.11（如有 1.5.10 设备同样测）开启「显示在输入框」，输入拼音使输入框显示预编辑文本，
   全选或部分选中，下滑触发「复制」：剪贴板应为选中文本；输入框文本与选区应保留，拼音不应变成汉字或消失。
2. 同上触发「全复制」：剪贴板应为输入框全部文本（含正在输入的拼音）；选区与文字保留。
3. 在微信（`com.tencent.mm`）中重复 1、2（`CopyAll` 走 `performContextMenuAction` 分支）。
4. 在「显示在候选栏」模式回归复制/全复制，确认仍能复制且选区保留。
5. 回归其它动作：剪切/全剪切（应删除选中并写剪贴板）、粘贴、全选、选前/选后、段前/段后、撤销/重做、
   滑移/滑选、打开应用、自定义指令、上滑符号提交，确认仍正常。
6. 侧边栏工具栏按钮配置为「复制」/「全复制」时重复 1、2。
7. 复制后继续打字/选候选应正常，没有残留输入状态。

## 6. 边界与后续

- 本次只豁免「复制」「全复制」。若后续反馈「全选」「剪贴板」等只读动作在「显示在输入框」模式下也有
  类似选区丢失，可按同样方式扩展 `isCopyAction` 的索引集合（当前只允许 1、2）。
- 不要把豁免扩大到剪切/粘贴等会修改文本的动作。
- 上滑符号的 `Bridge.stopInputAndCommitPinyin()` + `commitText(symbol)` 是提交符号所需，不要删除。
- 当前无可用 Android 设备，以上真机项未验证，需安装后执行。

## 7. 版本与产物

- 版本 `2.1.28`（`versionCode 20038`），签名证书不变（证书 SHA-256 `53e7b4c9a76b4fa767c8d1596aadab54b3d5d276ecf2e14596b98d105c25a7e8`，
  与 2.1.27 一致），可直接覆盖 2.1.27 安装。
- `dist/DoubaoGestureLSP-2.1.28.apk`：422,742 字节，SHA-256
  `37c4e6494b2f52be607344b22f478f16fcd6c7d4def403f1aeb84b1fb846848d`；`apksigner verify`（v2/v3）通过，
  `zipalign -c -v 4` 通过；APK 内 `swipe.dex` / `swipe_1_5_10.dex` 与上表哈希一致。
- `dist/DoubaoGestureLSP-2.1.28-unsigned.apk`：409,087 字节（zipalign/签名前）。
- 单测 22/22 通过：BridgeTest 8、KeyMapTest 7、SettingsAugmentTest 2、UpdateCheckerTest 4、SettingsActivityTest 1。
- 备份：`backups/DoubaoGestureLSP-2.1.28.apk`、`backups/DoubaoGestureLSP-2.1.28-source.zip`、
  `backups/SHA256SUMS-2.1.28.txt`、`backups/runtime-src-1.5.10-2.1.28/swipe/`（1.5.10 修改后的反编译源快照）。
