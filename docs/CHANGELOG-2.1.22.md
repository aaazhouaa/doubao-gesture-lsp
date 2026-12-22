# 2.1.22 变更记录：修复旧版「检测更新」HTTP 403（GitHub API 限流）

版本 `2.1.22`（`versionCode 20032`），签名证书不变，可直接覆盖安装。

## 为什么旧版会失败

截图来自 2.1.20/2.1.21 的「检测更新」：状态显示
`检查更新失败：请检查网络（IOException：HTTP 403）`。

- 旧版 `UpdateChecker.fetchLatest()` 请求的是 `https://api.github.com/repos/screaminrain/doubao-gesture-lsp/releases/latest`。
  GitHub 对**未认证的 REST API** 按出口 IP 限流：**每小时 60 次**，用完即返回 HTTP 403
  （响应体是 `API rate limit exceeded ...`，不是用户本地断网）。
- 同一出口 IP 的设备/同一网络共用这 60 次额度；发布脚本的大量 API 调用也把额度耗到 `remaining: 0`。
- 旧代码只抛 `IOException("HTTP 403")`，界面统一包成「请检查网络」，文字有误导。

## 2.1.22 的修复

- 不再请求 `api.github.com`。改用 GitHub 网页地址
  `https://github.com/screaminrain/doubao-gesture-lsp/releases/latest`：
  它 302 跳到 `/releases/tag/v2.1.21`（HttpURLConnection 自动跟随），从最终 URL 解析 tag，
  没有 REST API 的 60 次/小时限制。`fetchLatest()` 还会从 HTML 的 `/releases/tag/...` 链接兜底解析 tag。
- 删掉 `RELEASES_API` 常量；`html_url` 用最终 URL；`body` 置空（更新弹窗显示「前往下载」）。
- 错误文案改为 `检查更新失败：<异常类>: <消息>`，不再一律说「请检查网络」。
- `CURRENT_VERSION = "2.1.22"`。

## 验证

- 单测 22/22 通过；`assembleRelease`、`zipalign -c -v 4`、`apksigner verify`（v2/v3）通过
- APK：`dist/DoubaoGestureLSP-2.1.22.apk`，250,648 字节，SHA-256 `BC923331E13DD49CE82EF4CA798A1F1145E8D8CCB463F03884F71DE352EFAD90`
- `swipe.dex` 未变：392,760 字节，SHA-256 `DA74402957D681BA84772708C0557FAB8175CD87F7DA1CA69808C544200E1396`
