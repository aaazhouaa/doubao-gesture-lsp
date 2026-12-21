# 2.1.15 变更记录：修复“列表里的应用启动失败”

版本 `2.1.15`（`versionCode 20025`），签名证书不变，可直接覆盖安装。

## 根因

应用列表现在来自模块进程（完整），但**启动**仍在豆包输入法进程里执行：

```java
intent = context.getPackageManager().getLaunchIntentForPackage(pkg);  // ← 对输入法不可见的包返回 null
```

`getLaunchIntentForPackage()` 是包可见性过滤的查询 API，输入法进程看不到的包一律返回 `null`，
于是这些应用"能选但打不开"。只有原先进程内可见的那批应用能启动——与反馈完全吻合。

## 改动

### 1. 列表通道携带启动 Activity

`AppListReceiver`（推送 + JSON）与 `AppListProvider` 新增 `activity` 字段（`ResolveInfo.activityInfo.name`），
选择器选中后写入 `swipe_open_app_act_<键码>`。手动修改包名会自动清空该字段。

### 2. 启动改为四级策略（`AppLauncher`）

| 顺序 | 方式 | 说明 |
| --- | --- | --- |
| 1 | root `am start -n pkg/activity` | root 身份不受可见性限制；小窗模式带 `--windowingMode` |
| 2 | 显式 `ComponentName` + `startActivity` | 不经 `PackageManager` 查询；小窗走 `ActivityOptions` |
| 3 | `getLaunchIntentForPackage()` | 旧的可见包路径 |
| 4 | root `monkey -p pkg -c android.intent.category.LAUNCHER 1` | 不需要 Activity 兜底 |

整个启动过程在后台线程执行，不阻塞输入法。

### 3. smali

- `FunctionManager.OpenApp(I)` 读取 `swipe_open_app_act_<键码>` 并以四参调用
  `AppLauncher.launch(Context, pkg, activity, modeSpec)`
- `KeyConfigSaveClick` 保存、`KeySwipeConfigSaveClick` 清除该键
- `tools/build-swipe-dex.py` 同步以上补丁

## 升级注意

**旧配置只存了包名，没有 Activity**——升级后请在按键配置里重新「选择应用」一次，
让新版本把启动 Activity 写进去；否则这些键只能靠 root `monkey` 兜底（能启动但小窗失效）。
