# 2.1.11 变更记录：小窗选项精简 + 应用列表改用 root 通道

版本 `2.1.11`（`versionCode 20021`），签名证书不变，可直接覆盖安装。

## 1. 小窗口模式选项精简

| 之前 | 现在 |
| --- | --- |
| 不使用小窗（全屏打开） | 不使用小窗（全屏打开） |
| 自动检测（ColorOS · 100） | **小窗模式** |
| 自定义窗口模式（+ 数值输入框） | 已删除 |

- 删除「自定义窗口模式」条目与数值输入框
- 「自动检测（ColorOS · 100）」改名为「小窗模式」，行为不变（仍按 ROM 自动取窗口模式值）
- 存储值仍为 `off` / `auto`；历史上存过的具体数值（如 `100`）会被当作 `auto` 处理

## 2. 应用列表仍不全 → 新增 root 通道

上一版的 ContentProvider 方案在你的设备上仍然只显示部分应用：设置页跑在豆包输入法进程里，
Android 11+ 的包可见性不仅限制 `queryIntentActivities`，也会让宿主进程**无法访问模块 APK 的
ContentProvider**（模块包对宿主不可见）。

本版新增一条不依赖可见性的通道（`AppListReceiver` + root）：

```
点「选择应用」
  └─ su -c 'rm -f /data/data/work.doubao.gesture/files/applist.json;
            am broadcast -n work.doubao.gesture/.runtime.AppListReceiver
                        -a work.doubao.gesture.action.DUMP_APPS;
            循环等待文件出现后 cat'
        └─ 模块自己的进程（有 QUERY_ALL_PACKAGES）枚举全部可启动应用
           → 写入 JSON（label / pkg / icon 的 base64 PNG）
        └─ 宿主通过 su 读回并解析
```

加载优先级：

| 顺序 | 通道 | 条件 |
| --- | --- | --- |
| 1 | root（su 广播 + 读文件） | 检测到 `su` 可用 |
| 2 | 模块 ContentProvider | 宿主能访问模块包时 |
| 3 | 进程内 `queryIntentActivities` | 兜底（受可见性限制，列表不全） |

枚举在后台线程执行，对话框显示「正在加载应用列表…」，完成后显示「共 N 个应用」。

**需要给「豆包输入法」授予 root**（Magisk/KernelSU 弹窗），否则会退回第 2/3 通道，列表依旧不全。

## 代码改动

| 文件 | 改动 |
| --- | --- |
| `app/src/main/java/work/doubao/gesture/runtime/AppListReceiver.java` | 新增：模块进程枚举全部应用并写 JSON |
| `app/src/main/java/work/doubao/gesture/runtime/AppPicker.java` | 新增 root 通道，优先级 root → provider → 本地 |
| `app/src/main/java/work/doubao/gesture/runtime/AppLauncher.java` | `runSu` 支持超时并公开为 `runSuCommand(command, timeoutSeconds)` |
| `app/src/main/java/work/doubao/gesture/runtime/AppLaunchSettings.java` | 小窗下拉精简为两项，删除自定义数值输入框 |
| `app/src/main/AndroidManifest.xml` | 注册 `AppListReceiver`（`:applist` 进程） |

## 验证

- 单测、`assembleRelease`、`zipalign -c -v 4`、`apksigner verify`（v2/v3）通过
- APK 内含 `AppListReceiver` / `AppListProvider` / `AppLauncher` / `AppPicker`；`swipe.dex` 与源码一致
