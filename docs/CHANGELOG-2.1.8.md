# 豆包下滑手势 2.1.8 变更记录（删除自定义按键音效）

> 基线：官方豆包输入法 `com.bytedance.android.doubaoime` **1.5.10 / 100510012 / arm64-v8a**。
> 上游版本：2.1.7（`versionCode 20017`）。本版在 2.1.7 基础上只删除“自定义按键音效”，其余功能不变。

## 1. 背景

设置页“附加功能”底部原本有“自定义按键音效”开关（`custom_sound_enabled`）以及 4 个编辑行：
`按键音1-功能键`、`按键音2-普通键`、`按键音3-回车/确认`、`按键音4-删除键`。按用户要求，将这一组开关和 4 行编辑入口全部从设置界面删除，并同时停用运行时播放自定义音效的 Hook。

## 2. 修改清单

| 文件 | 修改 |
| --- | --- |
| `runtime-src/swipe/SwipeSettingsUI.smali` | `createExtraSettings` 中删除 `.line 3499`–`3503` 对应的整块：`custom_sound_enabled` 开关 + 4 次 `createSoundEditorRow(...)` 调用。删除后“常用语点击置顶”下方直接是“横屏9键数字全宽（重启输入法生效）”，其余输入项、开关项和顺序不变 |
| `app/src/main/resources/swipe.dex` | smali 3.0.10 从 `runtime-src` 重新汇编；392,144 字节，SHA-256 `0FB7BFA4259E5CDB45752CBB3A83F264269689DA2612DFEBF7D2D5A510582084` |
| `app/src/main/java/work/doubao/gesture/runtime/RuntimeBootstrap.java` | `start()` 不再调用 `installCustomSoundHook()`；删除该方法及 `mThemeGetInstance`、`mPlayCustomSound` 字段，不再 Hook `UserInteractiveManagerNext.c(KeySound,float)`，不再调用 `ThemeManager.playCustomKeySound` |
| `tools/build-swipe-dex.py` | 新增 `SOUND_BLOCK_OLD` 常量，在重写 `SwipeSettingsUI.smali` 时精确删除该音效块（找不到即 `SystemExit` 报错），再从供体重建；2.1.7 的九键恢复逻辑保持不变 |
| `app/build.gradle` / `tools/sign-release.ps1` | `versionCode 20018` / `versionName 2.1.8`；签名脚本 `$version = '2.1.8'` |
| `README.md` | 更新为 2.1.8：交付物、功能范围（附加功能不再含自定义按键音）、关键适配、Hook 策略、验证记录、真机验收项与已知边界 |

未改动：`ThemeManager`、`SwipeSettingsUI$Sound*` 等供体类仍保留在 `swipe.dex` 中作为未调用代码，不占界面、不参与运行时；`SharedPreferences` 中旧的 `custom_sound_enabled` / `sound_*` 键不做主动清理，但已无任何读取或播放路径。

## 3. 验证结果

- 单元测试 **18/18 通过**：`BridgeTest` 8、`KeyMapTest` 7、`SettingsAugmentTest` 2、`SettingsActivityTest` 1。
- 发布构建成功：`versionCode=20018`、`versionName=2.1.8`、包名 `work.doubao.gesture`。
- `apksigner verify`：v2/v3 通过，签名证书 SHA-256 `53e7b4c9a76b4fa767c8d1596aadab54b3d5d276ecf2e14596b98d105c25a7e8`（与 2.1.6/2.1.7 相同，可覆盖安装）。
- `zipalign -c -v 4`：通过。
- APK SHA-256：`94159438BB2718AA19D87572EBD1B8750AF58824508A98C11D12A02F9D6FC608`。
- APK 内 `swipe.dex` SHA-256：`0FB7BFA4259E5CDB45752CBB3A83F264269689DA2612DFEBF7D2D5A510582084`（与 `app/src/main/resources/swipe.dex` 一致）。
- 2.1.7 → 2.1.8 dex baksmali 全量对比：286 个类中仅 `SwipeSettingsUI.smali` 变化。
- `createExtraSettings` 反汇编核对：不再出现 `custom_sound_enabled`、`createSoundEditorRow` 及任何 `Sound`/`sound` 字样；仍包含全部其它附加功能项和 `landscape_numeric_fullwidth` 开关。
- `RuntimeBootstrap.java` 中 `installCustomSoundHook`、`custom_sound_enabled`、`mPlayCustomSound`、`mThemeGetInstance`、`KeySound` 引用均为 0。
- 用供体 1.5.6 原始 smali 运行更新后的 `tools/build-swipe-dex.py` 全量重建，输出 dex 与交付 dex 哈希完全一致。
- 未执行：真机安装后的界面渲染、按键音不再播放与九键端到端验收（本机无 Android 设备）。

## 4. 真机验收与回滚

1. 覆盖安装 `DoubaoGestureLSP-2.1.8.apk` 后重启输入法，打开模块设置 → 展开“附加功能”向下滚到底。
2. 确认“常用语点击置顶”下方直接是横屏 9 键开关；“自定义按键音效”开关及“按键音1-功能键 / 按键音2-普通键 / 按键音3-回车/确认 / 按键音4-删除键”四行均已消失。
3. 若旧配置曾开启 `custom_sound_enabled=true`，分别按普通键、功能键、回车、删除，确认只播放系统/输入法原生按键音，不播放旧自定义音效；`DoubaoGesture` 日志中不再出现 `custom key sound hook installed`。
4. 确认九键“9键上滑/下滑”卡片、26 键、标签、横屏开关等其余功能不受影响。
5. 回滚：覆盖安装 `backups/DoubaoGestureLSP-2.1.6.apk` 或 `dist/DoubaoGestureLSP-2.1.7.apk`（同签名）；源码可用 `backups/DoubaoGestureLSP-2.1.6-before-9key-restore.zip` 或 `dist/DoubaoGestureLSP-2.1.7-source.zip` 还原。
