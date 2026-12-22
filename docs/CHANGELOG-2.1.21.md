# 2.1.21 变更记录：检测更新卡片文案与双按钮改版

版本 `2.1.21`（`versionCode 20031`），签名证书不变，可直接覆盖安装。

## 界面改动（`UpdateChecker.addSection`）

- 说明文字：`通过 GitHub Releases 查询最新版本（用户联网即可，不需要自建服务器）。`
  改为 `通过 GitHub Releases 查询最新版本。`（删掉截图里红线划掉的括号说明）。
- 原单个「检测更新」大按钮拆成一行两个等宽按钮：
  - 左：**检查更新** → 原有检测更新逻辑（GitHub Releases API、版本比较、更新弹窗）。
  - 右：**GitHub** → `openUrl(context, UpdateChecker.PROJECT_URL)`，打开
    `https://github.com/screaminrain/doubao-gesture-lsp`。
- `UpdateChecker.PROJECT_URL = "https://github.com/screaminrain/doubao-gesture-lsp"` 新增常量。
- 标题「检测更新」、当前版本/状态行、更新成功后的对话框均不变。

## 验证

- 单测 22/22 通过；`assembleRelease`、`zipalign -c -v 4`、`apksigner verify`（v2/v3）通过
- APK：`dist/DoubaoGestureLSP-2.1.21.apk`，246,552 字节，SHA-256 `0AD19379464D697B967ED5492D7AA6F99F70E9E0514BAC3DCFF8689E734F75D7`
- `swipe.dex` 未变：392,760 字节，SHA-256 `DA74402957D681BA84772708C0557FAB8175CD87F7DA1CA69808C544200E1396`
