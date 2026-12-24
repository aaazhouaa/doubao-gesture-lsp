# 2.1.31 变更记录：修复设置页 26 键面板部分机型显示不全

版本 `2.1.31`（`versionCode 20041`），签名证书不变，可直接覆盖 2.1.30 及更早版本安装。

## 问题现象

部分修改过系统 DPI / 字体缩放的设备上，进入“下滑手势设置”并展开“26键下滑”后，只显示 QWERTYUIOP 与 ASDFGHJKL 两排，第三排 ZXCVBNM 以及下方的“下滑标签”“附加功能”“备份与恢复”均消失，页面也无法继续下滑查看。

## 根因

- 键盘行使用 `TableRow` 布局，并为第二、三排的水平居中插入了 `width=0, height=WRAP_CONTENT` 且带 `weight` 的空白占位 `View`。
  在 `LinearLayout`（`TableRow` 的父类）的测量流程中，`weight` 除了参与水平分配外，还会参与竖直方向的剩余空间分配；
  当外层 `ScrollView` 的子容器高度被限制为视口高度（未指定 `ScrollView.LayoutParams` 时默认 `MATCH_PARENT`）时，
  第二排占位 `View` 的高度会被拉伸到数千像素，把第三排字母键和后续所有设置卡片挤出可视区域。
- 键盘按键的边距与内边距使用硬编码 px，未随 density 换算为 dp；`TableLayout` 共享列宽导致个别标签文字较长时整列宽度不均、按键错位。

## 修复内容

- 26 键三排及 9 键键盘行改用横向 `LinearLayout` + 固定权重等分（`layout_width=0dp, layout_weight=1`），关闭基线对齐，避免行高被拉伸或按键高低错位。
- 空白居中占位 `View` 的 `layout_height` 固定为 `1px`，只参与水平权重分配。
- `createSettingsUI` 中给 `ScrollView` 的子容器显式指定 `WRAP_CONTENT` 高度，使内容超高时可正常纵向滚动。
- 按键卡片间距、内边距、圆角文字间距统一按 `dp` 换算，适配不同 DPI 与字体缩放；标签字号微调并限制最多两行，防止“全选/全剪切”等文字撑乱整排高度。
- `SettingsAugment` 中额外加入兼容修复：针对 1.5.10 使用的预编译 `swipe_1_5_10.dex`，在挂载设置页时自动修正旧 `TableRow` 占位 View 的固定高度与 `ScrollView` 子容器高度。
- 新增 Robolectric 回归测试 `SwipeSettingsLayoutTest`，覆盖 `density = 2.0 ~ 5.0`、`fontScale = 1.0 / 1.3` 下三排键位的高度、相邻行距与字母顺序。

## 验证

- 单元测试 24/24 通过（含新增多 DPI / 字体缩放布局回归测试）。
- `apksigner verify`（v2/v3）与 `zipalign -c` 通过；签名证书 SHA-256 与 2.1.30 完全一致（`53e7b4c9…5a7e8`），可直接覆盖安装。
- 发布产物 `DoubaoGestureLSP-2.1.31.apk`：SHA-256 `8931AC8A7529E7A3BA60EA908F19639139A1C9172E50005A00EFADE9A5B29B8F`。
