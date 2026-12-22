# 豆包下滑手势 2.1.18 维护手册（增量）

> 当前版本：`2.1.18` / `versionCode 20028`，包名 `work.doubao.gesture`。
> 2.1.17 的 app: 自定义指令小窗见 [MAINTENANCE-2.1.17.md](MAINTENANCE-2.1.17.md)，2.1.16 基础见 [MAINTENANCE-2.1.16.md](MAINTENANCE-2.1.16.md)。

## 1. 裸 URI 自定义指令适配小窗（2.1.18）

### 根因

`FunctionManager.executeSingleCustomCommand(String, int)` 中，`app:` / `text:` / `ai:` / `sh:` 等前缀都没命中时，
会落到末尾的裸 URI 分支（`:cond_2c`，原 `.line 846` 起）：
`Intent.parseUri(p0, v8)` → `addFlags(FLAG_ACTIVITY_NEW_TASK)` → `Context.startActivity(Intent)`。
这条旧路没有读 `swipe_open_app_mode_<键码>`，也没走 `AppLauncher`，所以 `aitoolbar://scan` 这种指令只能全屏。

### 改动

`FunctionManager.smali` 的 `:cond_2c` 整段（原 `:try_start_6`…`:catchall_6`…`:goto_12`）替换为：

```
invoke-static {p1}, Lwork/doubao/gesture/runtime/AppLaunchSettings;->modeKey(I)Ljava/lang/String;
move-result-object v2
invoke-static {v2}, Lswipe/SwipeManager;->getConfigValue(Ljava/lang/String;)Ljava/lang/String;
move-result-object v2
invoke-static {v1, p0, v2}, Lwork/doubao/gesture/runtime/AppLauncher;->launchUri(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
return-void
```

- `p0` = 原始命令串（`aitoolbar://scan` 等），`p1` = 本键键码，`v1` = application context。
- `AppLauncher.launchUri(Context,String,String)`：先 `launchUriViaModule`（ordered broadcast，`LaunchReceiver.EXTRA_URI`），
  再 `launchUriInternal`（`Intent.parseUri(uri,0)`、`FLAG_ACTIVITY_NEW_TASK`、`startWithMode(context,intent,mode)`）；
  有 root 时 `startViaShellUri`（`am start --windowingMode <mode> -a android.intent.action.VIEW -d '<uri>'`，单引号转义 `'` → `'\''`）。
- `LaunchReceiver.onReceive` 读 `EXTRA_URI` 后，`start(context,pkg,activity,mode,uri)` 新五参版本：
  `uri != null && !uri.isEmpty()` → `Intent.parseUri(uri,0)` → `FLAG_ACTIVITY_NEW_TASK` → mode>0 用 `AppLauncher.buildFreeformOptions(context,mode)` → `context.startActivity(intent, options)`。
  无 URI 时走原 pkg/activity 逻辑不动。
- `tools/build-swipe-dex.py`：`URI_COMMAND_WINDOW_PATCHES` / `apply_uri_command_window_patches()`，
  在 `apply_custom_command_window_patches()` 之后调用；锚点是 2.1.17 的源码文本（`FunctionManager` 的 `.line 846 :cond_2c`），缺锚点会 `SystemExit`。

### 注意

- 支持的是「未匹配任何前缀」的裸 URI（`Intent.parseUri` 能解析的写法）；`app:`、`text:`、`sh:` 等原有前缀走各自分支，不受影响。
- URI 的 `modeSpec` 仍是同键 `swipe_open_app_mode_<键码>`；没有该值（`getConfigValue` 返回 `none`）→ `resolveMode=0` 全屏。
- 新增 Java 方法的 log 文案：`module uri launch` / `module freeform uri launch <uri> mode=<n>` / `module uri launch: timeout` / `shell uri launch failed for <uri>` / `uri launch failed for <uri>`。

## 2. 2.1.18 校验值

```text
swipe.dex SHA-256  DA74402957D681BA84772708C0557FAB8175CD87F7DA1CA69808C544200E1396
swipe.dex          392,760 字节 / 286 个类
APK SHA-256        5E84B89F639BC525E9F9948897803F6C5C5B654E0296E2F554BD2C54724FF3B5
APK                246,552 字节
signing-cert       53e7b4c9a76b4fa767c8d1596aadab54b3d5d276ecf2e14596b98d105c25a7e8
```

## 3. 真机回归

1. 任意键自定义下滑指令填 `aitoolbar://scan` → 小窗口模式选「小窗模式」→ 确定 → 下滑：应小窗启动扫描页。
2. 同键改为普通 `https://...` 或其它 URI：同受小窗模式控制。
3. `app:` 指令与 `openapp` 动作（2.1.17）小窗仍正常。
4. 无 root 的机型走模块进程 `LaunchReceiver` 的 `getLaunchIntent/parseUri` 路径；仍失败时回退普通 `startActivity` 全屏，不崩溃。
