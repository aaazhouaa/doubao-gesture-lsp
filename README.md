<img width="2780" height="1264" alt="豆包下滑手势介绍图" src="https://github.com/user-attachments/assets/a4e2ce8f-f2cf-4d22-b210-90e44c0449a5" />

# 豆包下滑手势 · 独立 LSPosed 模块 2.1.24

面向官方豆包输入法 1.5.10（versionCode 100510012）的独立 LSPosed 模块，包名 `work.doubao.gesture`。不修改官方 APK，不依赖修改版输入法的 `libdbi.so` / `liblsplant.so`。

## 功能

- 9 键上滑/下滑、26 键下滑、下滑标签、上滑符号
- 下滑动作「打开应用」，可选小窗启动
- 自定义下滑指令：`app:<包名>` 与裸 URI（如 `aitoolbar://scan`）同样支持小窗
- 设置页底部「检测更新」（GitHub Releases 多源检测，无需自建服务器）
- 配置备份与恢复

## 安装

1. 安装官方豆包输入法 1.5.10，并启用 LSPosed。
2. 安装本模块 APK，在 LSPosed 中启用「豆包下滑手势」，作用域勾选豆包输入法。
3. 强制停止豆包输入法后重新打开。
4. 打开「豆包下滑手势」，进入设置页配置按键。

最新版下载见 [Releases](https://github.com/screaminrain/doubao-gesture-lsp/releases)。

## 横屏 9 键数字全宽

<img width="2780" height="1264" alt="横屏 9 键数字全宽" src="https://github.com/user-attachments/assets/39ac006e-dd57-4548-b36f-9625472e1158" />
