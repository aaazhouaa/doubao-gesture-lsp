# 豆包下滑手势 2.1.20 维护手册（增量）

> 当前版本：`2.1.20` / `versionCode 20030`，包名 `work.doubao.gesture`。

## 1. 设置页底部「检测更新」

- 新类 `work.doubao.gesture.runtime.UpdateChecker`：
  - `CURRENT_VERSION = "2.1.20"`（**每次发版要和 app/build.gradle 的 versionName 同步改**）
  - `RELEASES_API = https://api.github.com/repos/screaminrain/doubao-gesture-lsp/releases/latest`
  - `RELEASES_PAGE = https://github.com/screaminrain/doubao-gesture-lsp/releases/latest`
  - `addSection(LinearLayout parent, Context context)`：白底圆角卡片「检测更新」+ 提示 + 状态行 + 按钮。
  - `checkUpdate(...)`：后台线程 `HttpURLConnection` GET（8s 超时，Accept: application/vnd.github+json，
    X-GitHub-Api-Version: 2022-11-28，User-Agent: DoubaoGestureLSP/2.1.20）→ JSON `tag_name` →
    `compareVersions` 数字段比较 → 有新版弹 `AlertDialog`（body 为更新说明，「前往下载」`ACTION_VIEW` `html_url`）。
  - `compareVersions(a,b)` public static，供 `UpdateCheckerTest` 单测。
- 入口挂载：`SettingsAugment.addBackupSection` 末尾（`card.addView(buttons, buttonsLp);` 之后）`UpdateChecker.addSection(parent, activity);`
  —— 这里就是 `SwipeSettingsUI.createSettingsUI` 最后加的那张「备份与恢复」卡片，所以排在设置页最底。
- `SettingsActivity`（点桌面图标打开的模块入口页）在 note 后也 `UpdateChecker.addSection(column, this);`。
- `AndroidManifest.xml` 加 `<uses-permission android:name="android.permission.INTERNET" />`（模块自身进程的 `SettingsActivity` 需要）。
  注入设置页在豆包输入法进程内运行，豆包输入法 manifest 已有 INTERNET，无需额外处理。
- 无自建服务器；只依赖 GitHub 公开 API。GitHub 未认证限流 60 次/小时/IP（个人正常点按钮够用）；异常时 status 显示「检查更新失败：请检查网络（…）」。

## 2. 2.1.20 校验值

```text
APK SHA-256   840D203ADDAA5A7F41E45107922DA32D6585B83AEE7593382BAA1E7B0C7C9A70
APK           246,552 字节
swipe.dex SHA DA74402957D681BA84772708C0557FAB8175CD87F7DA1CA69808C544200E1396
swipe.dex     392,760 字节
signing-cert  53e7b4c9a76b4fa767c8d1596aadab54b3d5d276ecf2e14596b98d105c25a7e8
```

## 3. 真机回归

1. 打开设置页滚到底 → 看到「检测更新」卡片与「当前版本：v2.1.20」→ 点「检测更新」。
2. 有网（能访问 api.github.com）：状态变「当前已是最新版本（v2.1.20，发布页 v2.1.16）」或发现新版提示。
3. 断网：显示「检查更新失败：请检查网络（…）」且按钮恢复可点。
4. 新建 tag `v2.1.21` 的 GitHub Release 后点 → 弹出更新说明 + 「前往下载」。
