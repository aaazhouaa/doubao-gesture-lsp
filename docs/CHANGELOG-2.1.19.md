# 2.1.19 变更记录：应用选择器「本进程受限」提示文字标红

版本 `2.1.19`（`versionCode 20029`），签名证书不变，可直接覆盖安装。

## 改动

「选择应用」对话框（`AppPicker.show`）的 `status` TextView 初始为灰色 `Color.rgb(108,116,128)`。
当列表来源回退到本进程（`finalSource.startsWith("本进程")`）时，显示的
「共 N 个应用（本进程受限，列表不全）。请先点一次桌面上的「豆包下滑手势」图标，再重新打开本对话框；或给「豆包输入法」授予 root。」
整段提示原先也是灰色，不够醒目。

- `AppPicker.java`：该分支 `setText` 前增加 `status.setTextColor(Color.RED)`，整行说明变红色。
- 其它来源（`模块推送` / `root` / `Provider`）的 `来源：…` 状态文字保持灰色（else 分支显式设回 `Color.rgb(108,116,128)`），加载中的「正在加载应用列表…」也不变。
- 未找到应用、空列表分支不动。

## 验证

- 单测 18/18 通过；`assembleRelease`、`zipalign -c -v 4`、`apksigner verify`（v2/v3）通过
- APK：`dist/DoubaoGestureLSP-2.1.19.apk`，246,552 字节，SHA-256 `8E0EC4DFBCF45E95BF3EAEEC6B76E79F7B61552F903A9AF0B5246C09ECC8796B`
- `swipe.dex` 未变：392,760 字节，SHA-256 `DA74402957D681BA84772708C0557FAB8175CD87F7DA1CA69808C544200E1396`
