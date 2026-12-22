# 豆包下滑手势 2.1.21 维护手册（增量）

> 当前版本：`2.1.21` / `versionCode 20031`，包名 `work.doubao.gesture`。

## 1. 检测更新卡片改版（2.1.21）

文件：`app/src/main/java/work/doubao/gesture/runtime/UpdateChecker.java` → `addSection`。

- `hint.setText("通过 GitHub Releases 查询最新版本。");`（原括号里的「用户联网即可，不需要自建服务器」已删）
- 一个全宽「检测更新」Button → 横向 `LinearLayout buttons` 两个等宽（weight 1，间隔 10dp，高 46dp）Button：
  - `check` 文本 `检查更新` → `checkUpdate(context, status, check)` 原逻辑
  - `github` 文本 `GitHub` → `openUrl(context, PROJECT_URL)`，`PROJECT_URL = "https://github.com/screaminrain/doubao-gesture-lsp"`
- 没改网络逻辑；`CURRENT_VERSION = "2.1.21"`。
- 注意：`UpdateChecker.CURRENT_VERSION` 与 `app/build.gradle` 的 versionName 要同步（每次发版都要）。

## 2. 2.1.21 校验值

```text
APK SHA-256   0AD19379464D697B967ED5492D7AA6F99F70E9E0514BAC3DCFF8689E734F75D7
APK           246,552 字节
swipe.dex SHA DA74402957D681BA84772708C0557FAB8175CD87F7DA1CA69808C544200E1396
signing-cert  53e7b4c9a76b4fa767c8d1596aadab54b3d5d276ecf2e14596b98d105c25a7e8
```
