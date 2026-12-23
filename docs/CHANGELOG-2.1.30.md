# 2.1.30 变更记录：修复设置页打不开、下滑手势失效（Java 运行时加载架构修复）+ 清理旧 smali 文件

版本 `2.1.30`（`versionCode 20040`），签名证书不变，可直接覆盖 2.1.29 及更早版本安装。
本版本取代存在「点击『打开下滑手势设置』无反应 / 下滑手势不生效」问题的 Java 化首版构建。

## 根因

- Java 化后的首版构建把 `swipe.*` 类编译进模块自身的 `classes.dex`，运行时改为直接按模块 APK
  路径创建 `DexClassLoader`。在豆包输入法进程内，这条加载路径与原版经过验证的独立运行时
  dex 隔离加载方式不同，导致运行时解析/初始化失败（`RuntimeBootstrap` 提前捕获异常退出）。
- 由于 `RuntimeBootstrap` 没有完成初始化，负责拦截设置页跳转并挂载下滑设置 UI 的 hook、
  键盘触摸 hook 均未安装：模块 App 首页可以正常打开，但点击「打开下滑手势设置」发出的
  Intent 落到宿主 Activity 后按其原逻辑直接结束，看起来像“按钮没反应”。

## 修复内容

- **恢复原版已验证的加载路径**：`swipe.*` 继续用纯 Java 编写（`app/src/main/java/swipe/`），
  但由 Gradle 在构建阶段单独编译（`compileSwipeJava` → `jarSwipeClasses` → `dexSwipeClasses`，
  经 D8 生成）为独立的 `swipe.dex` 资源；运行时恢复 `extractRuntimeDex()` 释放资源 +
  `DexClassLoader` 加载，父加载器使用 `DualClassLoader`（见 `RuntimeBootstrap.createSwipeLoader()`）。
- **修正 `swipe.NativeManager` 归属**：`DualClassLoader` 约定从模块类加载器解析
  `swipe.NativeManager`（模块 `Bridge` 的 Java shim）。因此构建脚本只把 `NativeManager.java`
  保留在模块 `classes.dex`，其余 `swipe.*` 全部只进入独立 `swipe.dex`，不重复打包。
  最终 dex 划分：
  - `classes.dex`：模块引导层、`work.doubao.gesture.*` 和 `swipe.NativeManager`；
  - `swipe.dex`：由 Java 源码构建的 1.5.11+ 运行时（287 个 `swipe.*` 类）；
  - `swipe_1_5_10.dex`：1.5.10 旧版兼容回退资源，未改动。
- **清理旧文件**：删除废弃的 smali 运行时快照 `runtime-src/`、旧 dex 重汇编脚本
  `tools/build-dex.ps1` 与 `tools/build-swipe-dex.py`、遗留的编译缓存与旧版产物；仓库仅保留
  当前 Java 构建流程所需的源码、测试、`tools/check-target-anchors.py` 与签名/构建脚本。
- 仓库与源码包中不分发第三方宿主编译桩 `app/libs/host/`；自行构建时请按 README 从官方
  豆包输入法 APK 提取转换后放到该目录。

## 验证

- 单元测试 23/23 通过（含新增测试：验证点击「打开下滑手势设置」发出指向宿主设置跳板
  Activity 且带 `work.doubao.gesture.OPEN_SETTINGS=true` 的 Intent）。
- 类加载器委派模拟验证通过：`swipe.NativeManager` 由模块类加载器提供，`SwipeManager`、
  `SwipeSettingsUI`、`SwipeSettingsActivity` 等由独立运行时类加载器提供。
- APK 内 dex 结构与 `DualClassLoader` 约定核对一致；`apksigner verify`（v2/v3）、`zipalign`
  校验通过；签名证书 SHA-256 与 2.1.27–2.1.29 完全一致，可直接覆盖安装。
- 发布产物 `DoubaoGestureLSP-2.1.30.apk`：SHA-256
  `638489b02744306f97c5296beadb613adbdac360e147a283a4db511740e4c7c`（校验值以 Release 中的
  `SHA256SUMS-2.1.30.txt` 为准）。
- 当前构建环境无 Android 真机连接，未进行真机端到端测试。安装后请在 LSPosed 中启用模块并勾选
  豆包输入法作用域，**强行停止豆包输入法**后重新打开再进入设置。
