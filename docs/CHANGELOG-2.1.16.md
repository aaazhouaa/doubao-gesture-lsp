# 2.1.16 变更记录：改由模块进程启动应用（WeType 方案分析）

版本 `2.1.16`（`versionCode 20026`），签名证书不变，可直接覆盖安装。

## 先说结论：WeType_Unique 是怎么做的

反编译 `WeType_Unique_1.30.0`（LSPosed 仓库同版本）后，它的“启动应用”实现是：

```java
// Lmiuiime/ӐᚷჰһႶ;->Ɵšᛋѱ(Context, String, InputMethodService, boolean)
pm = context.getPackageManager();
intent = pm.getLaunchIntentForPackage(pkg);      // 直接在宿主进程查询
if (intent == null) return false;
intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
FreeformLauncher.launch(context, intent, useFreeform, windowingMode);  // ActivityOptions 小窗
```

**它没有任何绕过**——就是在微信输入法进程里用 `getLaunchIntentForPackage`。
它能用是因为微信输入法宿主自身能看见这些包；它的应用列表枚举（`Lmiuiime/ӗġįჷҊ;->Ǡșȱɀƌ`）
里有一段判断 `context.getPackageName() == "com.hcc.wetypeunique"`，即列表在模块进程里枚举（完整），
但**启动仍然依赖宿主进程能解析 Intent**。

豆包输入法看不见这些包，所以照抄 WeType 无法解决“能选但打不开”。

## 本版方案：让模块进程来启动

| 环节 | 进程 | 能力 |
| --- | --- | --- |
| 列应用 | 模块进程（`QUERY_ALL_PACKAGES`） | 完整 ✅ |
| **启动应用** | **模块进程（新增 `LaunchReceiver`）** | `getLaunchIntentForPackage` 必定成功 ✅ |

流程：

```
输入法进程 sendOrderedBroadcast(ACTION_LAUNCH, pkg/activity/mode, resultReceiver)
  └─ 模块 :applist 进程（LaunchReceiver）
       ├─ getLaunchIntentForPackage(pkg)（或显式 ComponentName）
       ├─ mode>0 → AppLauncher.buildFreeformOptions() 小窗
       └─ startActivity(intent, options)
  └─ 结果码回传：RESULT_OK / RESULT_FAILED
失败（超时或 result=FAILED）→ 保留输入法进程内的四级兜底（root am start → 显式组件 → launcher intent → root monkey）
```

### 后台启动豁免

模块进程是被广播唤醒的后台进程，Android 10+ 默认禁止后台 `startActivity`。
豁免条件之一是调用方拥有 `SYSTEM_ALERT_WINDOW`，因此：

- 模块 APK 新增 `<uses-permission android:name="android.permission.SYSTEM_ALERT_WINDOW" />`
- 设置页「打开应用」区块新增 **「授予悬浮窗权限」** 按钮（跳转系统“显示在其他应用上层”页面，包名 `work.doubao.gesture`）

## 使用步骤

1. 安装 2.1.16
2. 打开按键配置 → 点 **「授予悬浮窗权限」** → 给「豆包下滑手势」打开“显示在其他应用上层”
3. 重新「选择应用」一次（写入启动 Activity）
4. 下滑测试

## 日志

```
module launch com.xxx            ← 模块进程启动成功
module freeform launch ... mode=100
module launch failed ...         ← 模块进程启动失败（常见原因：未授予悬浮窗权限）
module launch: timeout           ← 广播没送到
```
