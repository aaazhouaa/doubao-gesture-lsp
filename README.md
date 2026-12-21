# 豆包下滑手势 · LSPosed 模块

为官方豆包输入法 `1.5.10`（`com.bytedance.android.doubaoime`）提供可配置的 9 键 / 26 键上滑与下滑手势、上滑符号、下滑标签、配置备份，以及横屏 9 键数字全宽修复。

模块包名：`work.doubao.gesture`。不修改官方输入法 APK，不依赖修改版输入法的 `libdbi.so` / `liblsplant.so`。

## 下载

最新发布：[v2.1.8](https://github.com/screaminrain/doubao-gesture-lsp/releases/tag/v2.1.8)（恢复九键上滑/下滑、删除自定义按键音效）

APK 直接下载：[DoubaoGestureLSP-2.1.8.apk](https://github.com/screaminrain/doubao-gesture-lsp/releases/download/v2.1.8/DoubaoGestureLSP-2.1.8.apk) · 源码包：[DoubaoGestureLSP-2.1.8-source.zip](https://github.com/screaminrain/doubao-gesture-lsp/releases/download/v2.1.8/DoubaoGestureLSP-2.1.8-source.zip)

APK SHA-256：

```text
94159438BB2718AA19D87572EBD1B8750AF58824508A98C11D12A02F9D6FC608
```

## 功能

- **9 键上滑/下滑（2.1.7 恢复）**：恢复原供体被隐藏的 9 键（T9）卡片，`@#(1)`、`ABC(2)` … `WXYZ(9)` 及空格键逐键配置下滑动作、自定义指令、标签、上滑符号与外观。首次初始化默认 `4→全复制`、`5→全剪切`、`6→粘贴`；上滑未配置符号时保留宿主原生气泡，配置 `swipe_symbol_<键码>` 后提交该符号并替换键帽上方角标。
- **26 键下滑**：A–Z 逐键配置动作或自定义指令；默认 `C→全复制`、`X→全剪切`、`V→粘贴`。
- **下滑标签**：显示开关、字号、颜色、水平/垂直偏移（9 键与 26 键共用）。
- **上滑符号**：逐键自定义上滑符号、显示文字、字号、颜色、偏移；未配置自定义符号的键保留原生上滑行为。2.1.7 修复了九键键帽角标（如 `2`）与分组键码同为 `50` 被误判为主键文字、导致九键上滑符号不显示的问题。
- **附加功能**：下滑阈值、英文单字母模式、剪贴板/常用语相关选项、剪贴板自动关闭、横屏 9 键数字全宽。**2.1.8 已删除“自定义按键音效”开关、4 个按键音编辑行（功能键/普通键/回车确认/删除键）及运行时播放 Hook**，旧配置不再生效。
- **横屏 9 键数字全宽**：隐藏左侧分屏符号面板和顶部符号栏，数字区占满宽度。<img width="2780" height="1264" alt="Image_1797864157762" src="https://github.com/user-attachments/assets/39ac006e-dd57-4548-b36f-9625472e1158" />

- **备份与恢复**：设置页底部导出/导入 JSON，备份 9 键 / 26 键的下滑动作、自定义指令、标签、上滑符号与外观配置。
- **设置页精简**：只保留 9 键上滑/下滑、26 键下滑、下滑标签、附加功能与备份恢复。

动作表保留 21 项：`none / copy / copyall / cut / cutall / paste / pasteall / movecursor / moveselect / selectbefore / selectafter / selectall / parastart / paraend / undo / redo / clipboard / commonphrase / imepicker / togglebar / openswipe`。

自定义指令支持 `;;` 多指令，以及 `app:`、`key:`、`text:`、`hide`、`sh:`、`sh:su:`、`ai:`、裸 URI、`%s`。

## 安装

1. 安装官方豆包输入法 `1.5.10`，并确保已安装、启用 LSPosed。
2. 安装 [v2.1.8 Release APK](https://github.com/screaminrain/doubao-gesture-lsp/releases/tag/v2.1.8)（覆盖安装旧版即可，签名相同）。
3. 在 LSPosed 中启用“豆包下滑手势”，作用域只勾选 `com.bytedance.android.doubaoime`。
4. 强行停止豆包输入法，再重新打开。
5. 从桌面“豆包下滑手势”打开设置，或进入输入法“关于输入法 → 下滑手势”。

设置页“附加功能”中的“横屏9键数字全宽”修改后需要重启输入法。

## 构建

需要：

- JDK 17+（已验证 JDK 21）
- Android SDK Platform 37、Build-Tools 37
- Gradle 9.x（已验证 9.3.0）

```powershell
$env:JAVA_HOME = '<JDK 路径>'
$env:ANDROID_HOME = '<Android SDK 路径>'
$env:GRADLE_BAT = '<gradle.bat 路径>'
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\sign-release.ps1
```

首次运行 `sign-release.ps1` 会在本地 `keystore/` 自动生成一把发布密钥。**公开仓库不包含维护者的私钥和密码**；自行构建的 APK 使用自己的签名，不能覆盖安装维护者发布的 APK。若持续自用，请离线保存 `keystore/doubao-gesture-release.jks` 与 `keystore/keystore.properties`。

## 维护与新版本适配

- 详细修改点、踩坑与新版适配流程：[docs/MAINTENANCE-2.1.6.md](docs/MAINTENANCE-2.1.6.md)
- 2.1.7 / 2.1.8 变更记录：[docs/CHANGELOG-2.1.7.md](docs/CHANGELOG-2.1.7.md)（恢复九键上滑/下滑）、[docs/CHANGELOG-2.1.8.md](docs/CHANGELOG-2.1.8.md)（删除自定义按键音效）
- 输入法升级后的静态体检：

```powershell
python tools\check-target-anchors.py `
  --apktool-dir <新版解包目录> `
  --libkeyboard <新版解包目录>\lib\arm64-v8a\libkeyboard.so
```

脚本会核对 Java 方法/字段、Manifest、资源 ID、native 导出符号与指令特征。当前 1.5.10 共 24 项全部通过。

重新生成内嵌运行时（可选）：

```powershell
python tools\build-swipe-dex.py `
  --smali-dir <供体解包目录>\smali_classes4\swipe `
  --target-public <目标解包目录>\res\values\public.xml `
  --smali-runner <含 libs/*.jar 的 smali 依赖目录> `
  --java <java.exe> `
  --out app\src\main\resources\swipe.dex `
  --stage runtime-src
```

## 结构

```text
app/src/main/java/work/doubao/gesture/
  LegacyEntry.java           LSPosed legacy 入口
  SettingsActivity.java      模块启动页
  runtime/
    RuntimeBootstrap.java    主进程运行时与宿主 Hook
    Bridge.java              NativeManager 状态/配置/反射缓存
    KeyMap.java              drawText 键位矩形与键码
    SettingsAugment.java     备份恢复、顶部安全间距
app/src/main/java/swipe/
  NativeManager.java         供体 NativeManager 的纯 Java 替代
app/src/main/resources/swipe.dex
app/src/main/jniLibs/arm64-v8a/libdoubao_ime_patch.so
runtime-src/swipe/           适配后的供体 smali
tools/                       运行时生成、锚点体检、构建签名
```

主线触摸实现基于稳定版 2.1.2，不使用实验性的 2.2.0 混合闸门。

## 说明

- 本项目仅供学习研究与个人使用，不包含豆包输入法 APK。
- 目标版本为官方 `1.5.10 / 100510012`；其他版本可能因混淆名、资源 ID 或 native 指令变化而失效，请先运行锚点检查。
- `ai:` 指令与自定义 `sh:` 指令会按原逻辑执行；请只使用可信配置。
