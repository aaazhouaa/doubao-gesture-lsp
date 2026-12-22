# 豆包下滑手势 2.1.22 维护手册（增量）

> 当前版本：`2.1.22` / `versionCode 20032`，包名 `work.doubao.gesture`。

## 1. 检测更新 HTTP 403（GitHub API 限流）修复

`app/src/main/java/work/doubao/gesture/runtime/UpdateChecker.java`

- 旧：`RELEASES_API = https://api.github.com/repos/screaminrain/doubao-gesture-lsp/releases/latest`，未认证 REST API，60 次/小时/IP → 403。
- 新：`RELEASES_PAGE = https://github.com/screaminrain/doubao-gesture-lsp/releases/latest`。
  `fetchLatest()` 用 `HttpURLConnection` GET 并 `setInstanceFollowRedirects(true)`，`connection.getURL().toString()`
  得到 `.../releases/tag/v2.1.22`，`extractTag(finalUrl)` 取 tag；若取不到再 `extractTagFromHtml(text)` 正则
  `/releases/tag/([^\s"'<>?#&/]+)` 兜底。返回合成 JSONObject（tag_name / html_url；body 空）。
- 已删除 `RELEASES_API`；不要改回 `api.github.com`（除非带 token，但模块里不能放 token）。
- `catch` 的提示改为 `检查更新失败：<Exception>: <message>`（去掉「请检查网络」的误导措辞）。
- `CURRENT_VERSION = "2.1.22"`。`swipe.dex` 无变化。

## 2. 2.1.22 校验值

```text
APK SHA-256   BC923331E13DD49CE82EF4CA798A1F1145E8D8CCB463F03884F71DE352EFAD90
APK           250,648 字节
swipe.dex SHA DA74402957D681BA84772708C0557FAB8175CD87F7DA1CA69808C544200E1396
signing-cert  53e7b4c9a76b4fa767c8d1596aadab54b3d5d276ecf2e14596b98d105c25a7e8
```
