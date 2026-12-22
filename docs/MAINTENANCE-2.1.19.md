# 豆包下滑手势 2.1.19 维护手册（增量）

> 当前版本：`2.1.19` / `versionCode 20029`，包名 `work.doubao.gesture`。

## 1. 应用选择器「本进程受限」提示标红（2.1.19）

改点：`app/src/main/java/work/doubao/gesture/runtime/AppPicker.java` 的 `show(...)` 内 `main.post` 的 `status` 分支。

- `finalSource.startsWith("本进程")` 分支：`setTextColor(Color.RED)` 后设置
  「共 N 个应用（本进程受限，列表不全）。请先点一次桌面上的「豆包下滑手势」图标，再重新打开本对话框；或给「豆包输入法」授予 root。」。
- 其它来源 else 分支：`setTextColor(Color.rgb(108,116,128))`（恢复灰色）。
- `status` 初始值/颜色（`正在加载应用列表…`）不变。
- 只改 Java 层，不涉及 `swipe.dex`，故 2.1.19 的 `swipe.dex` 与 2.1.18 相同（`DA7440…1396`，392,760 字节）。

## 2. 2.1.19 校验值

```text
APK SHA-256   8E0EC4DFBCF45E95BF3EAEEC6B76E79F7B61552F903A9AF0B5246C09ECC8796B
APK           246,552 字节
swipe.dex SHA DA74402957D681BA84772708C0557FAB8175CD87F7DA1CA69808C544200E1396
signing-cert  53e7b4c9a76b4fa767c8d1596aadab54b3d5d276ecf2e14596b98d105c25a7e8
```
