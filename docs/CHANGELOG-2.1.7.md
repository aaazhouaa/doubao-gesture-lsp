# 豆包下滑手势 2.1.7 变更记录（恢复九键上滑/下滑）

> 基线：官方豆包输入法 `com.bytedance.android.doubaoime` **1.5.10 / 100510012 / arm64-v8a**。
> 上游版本：2.1.6（`versionCode 20016`）。本版只做九键恢复与对应修复，不合并 2.2.0 实验性混合触摸闸门。

## 1. 背景

2.1.0 为了界面精简，把原供体设置页里的 9 键卡片从入口隐藏了：`SwipeSettingsUI.createSettingsUI` 只调用
`create26KeySettings` / `createSwipeLabelSettings` / `createExtraSettings`，不再调用仍然保留在
`swipe.dex` 里的 `create9KeySettings`。因此九键（T9 拼音，kbdType=1）的配置入口消失，但底层运行时
（键码 `49..57`、默认动作 `52/53/54`、`SwipeManager.handleSwipe`、`ThemeManager.drawSwipeLabel`、
备份键筛选）一直都在。

## 2. 修改清单

| 文件 | 修改 |
| --- | --- |
| `runtime-src/swipe/SwipeSettingsUI.smali` | `createSettingsUI` 在 `create26KeySettings` 之前新增 `invoke-static {v1, p0}, Lswipe/SwipeSettingsUI;->create9KeySettings(Landroid/widget/LinearLayout;Landroid/content/Context;)V`；`create9KeySettings` 卡片标题由 `9键下滑` 改为 `9键上滑/下滑` |
| `app/src/main/resources/swipe.dex` | 用 smali 3.0.10 从 `runtime-src` 重新汇编；新 dex 392,344 字节，SHA-256 `DE53E262DE11FAF54BBA1491B13A2B894BA3D820C68D0A3834A33FE81ED5C10D` |
| `tools/build-swipe-dex.py` | `UI_METHOD_NEW` 同步加入 `create9KeySettings` 调用；对供体 `SwipeSettingsUI.smali` 做九键标题替换（`NINE_KEY_TITLE_OLD/NEW`），找不到标题即报错，避免以后重建 dex 又把九键隐藏 |
| `app/src/main/java/work/doubao/gesture/runtime/RuntimeBootstrap.java` | `replaceSwipeSymbol` 的主键帽判定从 `keycodeForText(normalizeCaption(original)) == owner` 改为 `KeyMap.isMainCaption(kbdType, original)`，修复九键键帽上方小数字角标（`ficon_text="1".."9"`）被误当主键文字而跳过上滑符号改写的问题 |
| `app/src/test/java/work/doubao/gesture/runtime/KeyMapTest.java` | 新增 2 项：九键分组文案是主键帽而数字角标不是；九键角标位置归属到对应分组 owner |
| `app/build.gradle` / `tools/sign-release.ps1` | `versionCode 20017` / `versionName 2.1.7`；脚本优先使用本机 `D:\tools\gradle\gradle-9.3.0`，不存在时回退旧路径 |
| `gradle.properties` | 新增 `android.overridePathCheck=true`，允许 AGP 读取桌面中文路径源码（测试仍应在 ASCII 路径执行） |
| `README.md` | 更新为 2.1.7：功能范围、安装使用、九键上滑说明、构建路径、验证记录与已知边界 |

## 3. 恢复后的九键能力

- 设置页第一张卡片即“9键上滑/下滑”（默认折叠，与 26 键卡片相同的 `createCollapsibleSection`）。
- 卡片内是 `createKeyboardGrid(..., 3)` 生成的 3×3 九宫格：`@#`(49)、`ABC`(50)、`DEF`(51)、`GHI`(52)、
  `JKL`(53)、`MNO`(54)、`PQRS`(55)、`TUV`(56)、`WXYZ`(57)，底部另有原供体的空格键(48)。
- 点击任意键走原 `KeyConfigClick` → `showKeyConfigDialog(context, keyCode, labelTextView)`，可配置：
  下滑动作（21 项）、自定义下滑指令（`;;` 多指令等）、标签文字、标签字号/偏移/颜色、上滑符号
  `swipe_symbol_<k>`、上滑显示文案 `swipe_symbol_display_<k>`、上滑符号字号/偏移/颜色。
- 保存走 `KeyConfigSaveClick` → `SwipeManager.saveSwipeConfig` → `updateCache` → `NativeManager.setConfigCache`
  → `Bridge.putConfig`，热更新无需重启输入法。
- 下滑：`onKeyboardTouch` 对 kbdType=1 命中 `KeyMap.lookup` 得到 49..57；向下过阈值后消费手势并
  `handleSwipe(1,…)` 执行动作，数字板 `5/8/9/10` 仍不触发。
- 上滑：配置了 `swipe_symbol_<k>` 的键，向上过阈值后取消宿主原生气泡/按键并提交该符号；未配置的键
  保持宿主原生上滑气泡（`fusiyin_bubble_*`）。
- 标签：`ThemeManager.getSwipeLabelForKeyText` 原生支持 kbdType=1；`drawText` after 中照常绘制。
- 备份/恢复：`SettingsAugment.isSwipeKey` 已覆盖 `48..57` 与 `label_`、`swipe_symbol_`、`swipe_custom_command_` 等键。

## 4. 上滑符号外观修复说明

官方 1.5.10 九键布局 `assets/skin/default/layout/input_kbd_pinyin9.xml` 中每个 `ButtonChar` 的主文案是
`ABC` 等分组字母，键帽上方角标为 `ficon_text="2"` 等数字；数字 `'2'` 的 ASCII 恰好等于分组键码 50。
旧逻辑 `keycodeForText(normalizeCaption(original)) == owner` 会把角标 `"2"` 误判为主键文字并直接返回，
导致 `swipe_symbol_50` 虽能提交、键帽角标却不变化。改用 `KeyMap.isMainCaption(kbdType, original)` 后：

- 九键 `ABC`/`@#` 等主键文案仍被识别为主键帽，不会进入改写；
- 九键角标 `"1".."9"` 不再被误判，按 `swipe_symbol_display_<k>` → `swipe_symbol_<k>` 改写并应用字号、
  偏移、浅/深色配置；
- 26 键的单字母主键判定与副符号判定保持原行为不变（有单元测试断言）。

## 5. 验证结果

- 单元测试 **18/18 通过**：`BridgeTest` 8、`KeyMapTest` 7、`SettingsAugmentTest` 2、`SettingsActivityTest` 1。
- 发布构建成功：`versionCode=20017`、`versionName=2.1.7`、包名 `work.doubao.gesture`。
- `apksigner verify`：v2/v3 通过，签名证书 SHA-256 `53e7b4c9a76b4fa767c8d1596aadab54b3d5d276ecf2e14596b98d105c25a7e8`（与 2.1.6 相同，可覆盖安装）。
- `zipalign -c -v 4`：通过。
- APK 内 `swipe.dex` SHA-256：`DE53E262DE11FAF54BBA1491B13A2B894BA3D820C68D0A3834A33FE81ED5C10D`。
- APK SHA-256：`34DFDC3BEBC6645B69D4A9A762C3DFD51D0F2D75AC7267467916A46E9D8F26CC`。
- 新旧 dex baksmali 全量对比：286 个类中只有 `SwipeSettingsUI.smali` 变化（新增九键调用 + 标题替换）。
- 未执行：真机 ART Hook、真实九键触摸/绘制/设置页端到端验收（本机无 Android 设备，模拟器不可用）。

## 6. 真机验收与回滚

1. 覆盖安装 2.1.7 后重启输入法；打开模块设置，确认首张卡片为“9键上滑/下滑”，展开后九宫格与空格键可见。
2. 点击九键任意键，确认弹窗可保存动作、标签、上滑符号。
3. 切到九键拼音：验证 `4/5/6` 默认全复制/全剪切/粘贴，或自定义动作；确认下滑后不额外输入数字/字母。
4. 给九键某键配置上滑符号，确认键帽上方角标同步显示该符号，上滑松手只提交一次符号；未配置的键保持原生气泡。
5. 若九键异常：在 LSPosed 中停用模块或覆盖安装 `backups/DoubaoGestureLSP-2.1.6.apk`（同签名）回滚；
   源码可用 `backups/DoubaoGestureLSP-2.1.6-before-9key-restore.zip` 还原。
