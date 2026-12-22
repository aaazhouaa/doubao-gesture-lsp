# 豆包下滑手势 2.1.17 维护手册（增量）

> 当前版本：`2.1.17` / `versionCode 20027`，包名 `work.doubao.gesture`。
> 目标：官方豆包输入法 `1.5.10`（`com.bytedance.android.doubaoime` / `100510012` / `arm64-v8a`）。
> 2.1.16 及更早的完整背景见 [MAINTENANCE-2.1.16.md](MAINTENANCE-2.1.16.md)。

## 1. 自定义下滑指令 app: 适配小窗（2.1.17）

### 改动

`SwipeManager.handleSwipe(III)` 的 `swipe_custom_command_<键码>` 分支（原
`invoke-static {p1}, Lswipe/FunctionManager;->executeCustomCommand(Ljava/lang/String;)V`）改为：

```
invoke-static {p1, v2}, Lswipe/FunctionManager;->executeCustomCommand(Ljava/lang/String;I)V
```

`v2` 是 `move v2, p0` 保存的当前键码（在 `nmGetCurrentKeycode()` 之后）。它在后续只被读取，未被覆盖。

`FunctionManager.smali`：

- 新增 `executeCustomCommand(Ljava/lang/String;I)V` 重载（原 `(Ljava/lang/String;)V` 保留成 `.locals 1` 的薄包装，内部 `const/4 v0, -1` 后调用新重载，供 CustomToolbar `cmd:` 按钮继续使用）。
- `executeSingleCustomCommand` 签名改为 `(Ljava/lang/String;I)V`，新增键码参数 `p1`（原方法未使用 p1，安全）。
- `app:` 分支不再用 `getPackageManager().getLaunchIntentForPackage()` + `startActivity()`，改为：

```
invoke-static {p1}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->actKey(I)Ljava/lang/String;
→ SwipeManager.getConfigValue(...)
invoke-static {p1}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->modeKey(I)Ljava/lang/String;
→ SwipeManager.getConfigValue(...)
invoke-static {v1, p0, v2, v3}, Lwork/doubao/gesture/runtime/AppLauncher;->launch(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
```

  `v1` 是 `getApplicationContext()`，`p0` 是 `app:` 后缀包名，`v2`=activity，`v3`=modeSpec。
  这样 `app:` 与 `openapp` 共用同一条 `AppLauncher` 链：模块进程 `LaunchReceiver` → root shell → 显式 ComponentName → getLaunchIntentForPackage → root monkey；mode 走 `AppLauncher.resolveMode()`（`auto`→`detectMode()`，`none`/`off`/空→0 全屏）。

### 注意

- 同键的 `swipe_open_app_mode_<键码>`、`swipe_open_app_act_<键码>` 是由按键配置对话框的「打开应用」区块（`AppLaunchSettings.currentMode()/currentActivity()`）在点「确定」时保存的；用「自定义下滑指令」也照常保存。不填「应用包名」输入框不影响 `app:` 指令（包名取指令文本）。
- `executeSingleCustomCommand` 里的 `const/high16 v3, 0x10000000` 是后面裸 URI 分支 `addFlags(v3)` 依赖的 `FLAG_ACTIVITY_NEW_TASK`，改 `app:` 分支时不要删。
- `tools/build-swipe-dex.py` 的 `CUSTOM_COMMAND_WINDOW_PATCHES` 必须在 `apply_app_launch_patches()` 之后应用（锚点基于 2.1.16 已打补丁的文本）；缺锚点会 `SystemExit`。

## 2. 小窗说明文字标红

`AppLaunchSettings.addSection` 两处 `label(...)` 的 `Color.rgb(108,116,128)` → `Color.RED`：

- `final TextView capability = label(context, "正在检测小窗能力…", 12, Color.RED);`（异步被 `AppLauncher.capabilityHint()` 的「未检测到 root：…」替换文本）
- `TextView overlayHint = label(context, "若部分应用打不开，请给「豆包下滑手势」授予悬浮窗权限：…", 12, Color.RED);`

另：顶部「打开应用」提示追加 `「自定义下滑指令」里的 app:<包名> 命令也使用这里的小窗模式。`

## 3. 2.1.17 校验值

```text
swipe.dex SHA-256    5316AEF32E11A6FDA5E9416FC118FAE7795402B3F78AEB2CBB47CFD5859DC0A4
swipe.dex            392,768 字节 / 286 个类
APK SHA-256          28D60B630A92EA57724C76A244AB02E4EBA1FF54F6212ACBA30FEFC9A356C33B
APK                  242,456 字节
signing-cert SHA-256 53e7b4c9a76b4fa767c8d1596aadab54b3d5d276ecf2e14596b98d105c25a7e8
```

## 4. 真机回归

1. 打开任意键配置 → 自定义下滑指令填 `app:com.resukisu.resukisu` → 小窗口模式选「小窗模式」→ 确定 → 下滑：应直接小窗打开（此前是全屏）。
2. 同一对话框的「未检测到 root：…」和「若部分应用打不开…」两段说明应为红色。
3. 不填自定义指令、仍用「打开应用」动作（openapp）：原小窗行为不受影响。
4. `app:包名;;text:hello` 复合指令：`app:` 部分走小窗，其余仍按原顺序执行。
5. 没有 `swipe_open_app_mode_<键码>`（旧配置）的键：`app:` 走全屏启动（`getConfigValue` 返回 `none` → resolveMode=0）。
