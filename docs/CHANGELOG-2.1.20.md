# 2.1.20 变更记录：设置页底部「检测更新」（GitHub Releases，无需自建服务器）

版本 `2.1.20`（`versionCode 20030`），签名证书不变，可直接覆盖安装。

## 功能

设置页最底部（备份与恢复卡片之后）新增「检测更新」卡片：

- 当前版本：`v2.1.20`
- 「检测更新」按钮：请求 GitHub Releases 最新发布接口
  `https://api.github.com/repos/screaminrain/doubao-gesture-lsp/releases/latest`，
  解析 `tag_name` 与当前版本比较。
  - 有新版本：状态行显示「发现新版本 vX（当前 v2.1.20）」，并弹出对话框显示 `body` 更新说明，
    「前往下载」用浏览器打开 `html_url`。
  - 无新版本：「当前已是最新版本（v2.1.20）」。
  - 失败：「检查更新失败：请检查网络（…）」。
- 模块自身入口页 `SettingsActivity` 底部同样加入该卡片；副标题的旧版本号 2.1.6 更正为 2.1.20。
- `app/src/main/AndroidManifest.xml` 新增 `<uses-permission android:name="android.permission.INTERNET" />`
  （豆包输入法宿主进程本身已有 INTERNET 权限，注入到设置页的代码在宿主进程中可联网）。

## 需要服务器吗？

**不需要自建服务器。** 更新源用 GitHub Releases 的公开 API：用户手机能访问 `api.github.com` 即可。
你只要按原流程在 GitHub 建 Release（tag 形如 `v2.1.20`，上传 APK）就会被检测到。
若面向无法访问 GitHub 的网络，可以另换一个可访问的静态 JSON 镜像（那才需要托管），第一版用 GitHub。

## 代码改动

| 文件 | 改动 |
| --- | --- |
| `app/src/main/java/work/doubao/gesture/runtime/UpdateChecker.java` | 新增：检测更新卡片、HttpURLConnection 请求、版本比较、更新对话框 |
| `app/src/main/java/work/doubao/gesture/runtime/SettingsAugment.java` | `addBackupSection` 末尾调用 `UpdateChecker.addSection(parent, activity)`（设置页最底） |
| `app/src/main/java/work/doubao/gesture/SettingsActivity.java` | 入口页底部加入 `UpdateChecker.addSection`；副标题 2.1.6→2.1.20 |
| `app/src/main/AndroidManifest.xml` | 新增 `INTERNET` 权限 |
| `app/src/test/java/work/doubao/gesture/runtime/UpdateCheckerTest.java` | 新增 4 条版本比较单测 |

## 验证

- 单测 22/22 通过（新增 `UpdateCheckerTest` 4 条）；`assembleRelease`、`zipalign -c -v 4`、`apksigner verify`（v2/v3）通过
- APK：`dist/DoubaoGestureLSP-2.1.20.apk`，246,552 字节，SHA-256 `840D203ADDAA5A7F41E45107922DA32D6585B83AEE7593382BAA1E7B0C7C9A70`
- `swipe.dex` 未变：392,760 字节，SHA-256 `DA74402957D681BA84772708C0557FAB8175CD87F7DA1CA69808C544200E1396`
