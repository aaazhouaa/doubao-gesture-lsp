# 豆包下滑手势 · 独立 LSPosed 模块 2.1.53

面向官方豆包输入法 1.5.10 / 1.5.11 的独立 LSPosed 模块，包名 `work.doubao.gesture`。不修改官方 APK，不依赖修改版输入法的 `libdbi.so` / `liblsplant.so`。

## 功能

- 9 键上滑/下滑、26 键下滑、下滑标签、上滑符号
- 下滑动作「打开应用」，可选小窗启动
- 自定义下滑指令：`app:<包名>` 与裸 URI 同样支持小窗
- 配置备份与恢复
- 剪贴板 / 常用语自动关闭与剪贴板点击置顶
- 数字键盘顶部符号栏默认关闭（竖屏 / 横屏均可单独开启）
- 文字编辑面板（注入豆包原生工具栏 `<I>` 图标，支持光标移动 / 选择 / 全选 / 退格 / 空格 / 回车 / 复制 / 剪切 / 粘贴 / 剪贴板；也可在下滑或侧栏动作中选择「文字编辑」）

## 安装

1. 安装官方豆包输入法 1.5.10 或 1.5.11，并启用 LSPosed。
2. 安装本模块 APK，在 LSPosed 中启用「豆包下滑手势」，作用域勾选豆包输入法。
3. 强制停止豆包输入法后重新打开。
4. 打开「豆包下滑手势」，进入设置页配置按键。

最新版下载见 [Releases](https://github.com/screaminrain/doubao-gesture-lsp/releases)。

## 维护文档

- 文字编辑面板维护与宿主适配说明：[`docs/TEXT_EDIT_MAINTENANCE.md`](docs/TEXT_EDIT_MAINTENANCE.md)
- 各版本更新记录：`docs/CHANGELOG-*.md`

## 构建（Java 源码）

本项目 1.5.11+ 的 `swipe.*` 运行时已全部改为 Java 源码，
位于 `app/src/main/java/swipe/`（41 个源文件，其中 `NativeManager.java`
是模块侧 shim）。Gradle 的
`compileSwipeJava` / `dexSwipeClasses` 任务会把它编译成独立的
`swipe.dex` 资源，运行时通过原版 `DexClassLoader` 加载；该 dex 是构建产物，
不提交到源码目录。

- `app/src/main/java/work/doubao/gesture/runtime/RuntimeBootstrap.java` 的
  `createSwipeLoader()` 在 1.5.11+ 从 APK 资源释放 `swipe.dex`，再用
  `DexClassLoader` 加载，父加载器为 `DualClassLoader`。`swipe.NativeManager`
  是模块 `Bridge` 的 shim，保留在模块 `classes.dex`，由模块类加载器提供。
- `app/src/main/resources/swipe_1_5_10.dex` 仅保留给豆包输入法 1.5.10 的
  旧版兼容回退（`versionCode < 100511012`），1.5.11+ 不会加载它。
- `app/libs/host/` 下的 4 个宿主 jar 只用于编译（`compileOnly`），
  不会打进模块 APK。它们是从官方豆包输入法 1.5.11 APK 提取的类编译桩，
  属于宿主专有代码，**不随本仓库分发**；从源码自行构建前，请将官方 APK 的
  `classes*.dex` 用 dex2jar（`d2j-dex2jar`）转换为 jar 后放入 `app/libs/host/`
  （`classes.jar`、`classes2.jar`、`classes3.jar`、`classes4.jar`）。

构建命令（Windows）：

```bat
set JAVA_HOME=D:\tools\jdk\jdk-21.0.13.1+2
set PATH=%JAVA_HOME%\bin;%PATH%
D:\tools\gradle\gradle-9.3.0\bin\gradle.bat -p . :app:testDebugUnitTest :app:assembleRelease --no-daemon --console=plain
powershell -NoProfile -ExecutionPolicy Bypass -File tools\sign-release.ps1
```

也可以直接执行 `powershell -NoProfile -ExecutionPolicy Bypass -File tools\rebuild.ps1`
一次完成单元测试、Release 构建、签名与 `apksigner` / `zipalign` 校验。

仓库不再包含 smali 运行时源码与旧的 dex 重汇编脚本；所有 1.5.11+ 运行时修改都在
`app/src/main/java/swipe/` 的 Java 源码中完成。

## 横屏 9 键数字全宽

<img width="2780" height="1264" alt="横屏 9 键数字全宽" src="https://github.com/user-attachments/assets/39ac006e-dd57-4548-b36f-9625472e1158" />
