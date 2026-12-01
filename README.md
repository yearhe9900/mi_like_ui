# mi_like_ui

小米风格（HyperOS 设计语言）Flutter UI 组件库：玻璃导航、折叠顶栏、搜索栏、
弹框等成套组件，像素级设计规格、明暗双模式、响应式布局。

组件视觉与动效规格取自设计度量（像素级测量），沉淀为分层清晰、可持续扩充的
组件库；渲染行为由视觉回归测试锁定。

## 文档

| 文档 | 内容 |
|---|---|
| [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) | 分层与依赖规则、目录地图、token 三层、命名规范、扩展流程、质量门 |
| [docs/MODULES.md](docs/MODULES.md) | 六个分层下每个模块的用途与关键接口 |
| [docs/USAGE.md](docs/USAGE.md) | 引入、最小骨架、主题 / 浮层 / 响应式配置、测试命令、常见坑 |
| 本文件 | 组件逐个的设计度量与用法、视觉截图、性能与路线图 |

## 特性

- **成套组件**：玻璃悬浮底部 / 侧边导航栏、胶囊标签行、胶囊按钮、搜索栏、
  大标题折叠顶栏、渐进模糊、主题卡片、弹框、锚定菜单、底部弹窗、悬浮工具栏、
  复选框、开关、滑条
- **连续圆角**：全库圆角为 Squircle（G2 连续曲率，HyperOS / iOS 标志性
  角形，边缘高光不打折），半径语义与度量值不变
- **明暗双模式**：全部组件提供深 / 浅两套配方，`MiThemeMode` 统一切换
- **像素级设计规格**：几何、排版、配色、动效曲线均以设计规格数值定义
  （见各组件 `*_metrics.dart`），跨字体排版稳定（基线锚定）
- **透明 / 磨砂体系**：模糊、叠色、玻璃膜参数集中在
  `MiTransparencyTokens` 单一来源，组件只引用不重复定义
- **响应式**：手机 / 平板 / 桌面三档断点，导航形态（底部栏 / 窄侧栏 /
  展开侧栏）、网格列数、等比缩放画布
- **桌面语义**：指针悬停叠色与卡片快捷操作条、键盘焦点环与 ⌘K 快捷键 ——
  触屏素材没有这些样张，按通行桌面惯例**推导**
- **性能预算化**：每帧模糊层数与覆盖面积入回归预算，防止渲染开销回退

## 快速开始

运行演示应用（含全部组件、明暗切换、三档窗口自适应）：

```bash
flutter run
```

演示外壳按**设备语境**自适应（web 按 user-agent 判定）：PC 端窄窗套手机壳、
宽窗套平板壳（模拟机身 + 外圈底色 + 投影）；移动端铺满全屏。Web 演示：
<https://yearhe9900.github.io/mi_like_ui/>

在应用中使用：

```dart
import 'package:mi_like_ui/mi_like_ui.dart';

// 底部导航栏（宽屏自动建议换侧栏，见「响应式」）
MiGlassNavBar(
  items: [
    MiGlassNavItem(label: '首页', painter: RollerIconPainter(ink)),
    MiGlassNavItem(label: '分类', painter: GridSparkleIconPainter(ink)),
    MiGlassNavItem(label: '我的', painter: SmileyBeretIconPainter(ink)),
  ],
  selectedIndex: 0,
  onTap: (i) => setState(() => _index = i),
  themeMode: MiThemeMode.dark,
);
```

`lib/mi_like_ui.dart` 是唯一对外 API 入口；`src/` 下未导出的实现属内部，
不承诺 API 稳定。

### 演示应用导览

| 页 / 分组 | 陈列内容 |
|---|---|
| 首页 | 头部区顶栏（搜索栏 + 胶囊标签）压高频横幅、主题卡网格、弹出面板（右下圆钮） |
| 分类 → Logo 展示 | `nav_icons.dart` 全量 logo |
| 分类 → 按钮展示 | `MiButton` 三态（关注 / 已关注 / 禁用）+ 大号 / 前置图标 / 文本形态 / 最小宽；`MiFloatingActionButton`（带投影 / 无投影 / 禁用） |
| 分类 → 组件展示 | 搜索栏两态 + 取消钮 `fade`、设置行（值文 / 开关 / 副标题）、开关三态（点按 / 拖拽）、复选框三态、滑条四态（连续 + 关键点 / 分档刻度 / 反向 / 禁用）、悬浮工具栏、桌面三态反馈（`MiPressable` / `MiHoverFeedback` / `MiFocusRing`）、响应式网格、菜单（单选 / 级联 / 多分组禁用）、菜单行独立陈列 |
| 分类 → 弹层与效果 | 弹框三位置与操作列表（声明式，壳内挂浮层）、命令式 `showMiDialog`（`await` 拿下标）、弹出面板（从触发行弹起）、底部弹窗（手柄下拉 / 遮罩收起）、渐进模糊 `MiGradientBlur`（含 σ 缩放滑杆 `MiSlider`） |
| 我的 | 大标题折叠顶栏、设置分组卡与行、外观模式（浅色 / 深色 / 跟随系统，单选菜单）、弹框入口 |
| 首页点搜索栏 | `MiCardPageRoute` 推入搜索页（下层页左移视差 + 压暗） |

## 组件总览

| 组件 | 说明 |
|---|---|
| `MiGlassNavBar` | 玻璃悬浮底部导航栏（果冻胶囊选中动效、可挂 FAB） |
| `MiGlassSideNavBar` | 玻璃悬浮侧边导航栏（宽屏 / 桌面形态，与底部栏同语义同配方） |
| `MiPillTabBar` | 胶囊分类标签行（选中胶囊磨砂透镜、出血滚动） |
| `MiButton` | 胶囊按钮（主 / 次级 / 文本三形态 × 常规 / 大号两档，可带前置图标与最小宽；禁用态与 `onPressed` 解耦） |
| `MiFloatingActionButton` | 浮动操作按钮（60dp 正圆 + 可选投影；填充即按压视觉、三态反馈走 `MiPressable`；底栏 / 侧栏的槽位圆钮就是它） |
| `MiActionEntry` / `MiActionEntryRow` | 纵向动作条目（图标在上文字在下的菜单格：按压淡出 / 高亮态 / 禁用降透明，三态走 `MiPressable`；行 = 等分横排） |
| `MiSearchBar` | 搜索栏（静态展示 / 可输入两态，磨砂与导航栏同源） |
| `MiSearchCancelButton` | 搜索取消按钮（搜索态配套） |
| `MiTopBar` | 大标题折叠顶部导航栏（渐进磨砂材质、可内嵌搜索栏 / 标签行、搜索态） |
| `MiGradientBlur` | 内容顶部渐进模糊（可独立使用，不依赖顶栏） |
| `MiThemeCard` | 预览卡片（竖向按度量比例，宽屏可换横版） |
| `MiSettingsCard` / `MiSettingsRow` / `MiSettingsTile` | 设置分组卡片与行（前导图标块 + 主 / 副文案 + 值文 / 尾部 + chevron，整行按压带，三态反馈走 `MiPressable`） |
| `MiDialog` | 弹框（遮罩 + 卡片、三档位置、两种形态：横排按钮 / 纵向操作列表、按压动效、高度上限 clamp）；命令式 `showMiDialog` 返回被点下标 |
| `MiPullUpPanel` | 弹出面板（从触发按钮弹起长高、弹簧动效、自定义高度与内容、无压暗） |
| `MiMenu` | 锚定菜单（贴着触发件弹出、右缘对齐 + 空间不足自动翻转；单选勾号 / 级联二级 / 多分组与整组禁用；弹簧缩放 + 单向揭示） |
| `MiMenuItemRow` | 菜单行：一行选项的公开形态（前导 + 主 / 副文案 + 行尾装饰），`MiMenu` 面板内部即用它渲染，也可单独铺在选项列表 / 对话框里 |
| `MiSnackbar` | 轻量消息条（自动收起、同类替换、可带动作钮；几何全推导） |
| `MiCheckbox` | 复选框（三态：开 / 关 / 半选，勾号淡入 + trim 划开；未选档与开关同源） |
| `MiBottomSheet` | 底部弹窗（只圆上两角、弹簧滑入滑出、手柄下拉关闭、遮罩；宽屏限宽居中） |
| `MiFloatingToolbar` | 悬浮工具栏（胶囊容器 + 固定几何投影 + 可选描边，只做容器） |
| `MiSwitch` / `MiSlider` / `MiPreferenceTile` | 表单控件三件（几何推导：弹簧吸附 + 拖拽切换 / 拖拽跟手 + 点按弹簧收敛 + 关键点 / 设置行） |
| `MiCardPageRoute` | 页面推入转场（右侧滑入 + 前缘圆角、下层页视差与压暗） |
| `MiScaledCanvas` / `MiResponsiveGrid` / `MiViewport` / `MiBreakpoints` | 断点判定、等比缩放画布、响应式网格（列数 / 单元宽上限） |
| `MiContentColumn` / `MiHoverFeedback` | 宽屏内容列限宽、指针悬停反馈（桌面语义） |
| `MiFocusRing` | 键盘焦点环 + Enter / Space 激活（桌面可达性） |
| `MiScrollBinder` | 滚动接线件：包住滚动体与消费者，位移经作用域广播（顶栏折叠免接线） |
| `MiPressable` | 统一反馈包装件：按压状态机 + 悬停叠色 + 焦点环（可点元素统一入口） |
| `MiTheme` / `MiThemeData` | App 级主题注入点：明暗模式一处声明，全库组件跟随；品牌强调色 / 页底色可注入（见「主题」） |
| `MiPopupHost` / `MiPopup` | 弹层单点渲染层：注册序即 z 序，不扰动页面栈；无宿主时就地渲染（兼容） |

## 组件

### 玻璃悬浮底部导航栏（MiGlassNavBar）

悬浮式玻璃材质底部导航栏，选中态为**高磨砂块**（暗色：白@28% 叠暗化、
不开洞；亮色：暖灰玻璃体 —— 实测参考里选中块几乎不透内容，不是透明
窗口），支持果冻形变的切换动效（按压挤压、拖拽跟随、弹簧沉降），可挂载
浮动圆钮（`MiGlassNavFab`）。

**规格**（详见 `MiGlassNavMetrics`）：栏高 55.4dp、左右边距 25.5dp、
单格宽 82.2dp、胶囊高 49.3dp、图标高 23.2dp、标签 10.5dp Medium；
FAB 直径 55.4dp。玻璃配方（σ = 9.0dp 磨砂、栏体遮罩、选中块、外缘高光）见
`MiGlassPalette` 与 `MiTransparencyTokens`。

导航条目由 `MiGlassNavItem`（标签 + 图标 painter）声明，`selectedIndex` /
`onTap(index)` 受控；`MiGlassNavFab` 可选，与栏体显隐契约、弹出曲线同源。

<img src="doc/preview/nav_dark.png" width="360" alt="深色模式导航栏" /> <img src="doc/preview/nav_light.png" width="360" alt="浅色模式导航栏" />

### 玻璃悬浮侧边导航栏（MiGlassSideNavBar）

底部栏的纵向形态，用于宽屏 / 桌面：容器宽 **> 600dp** 时建议改用侧栏
（判定函数 `MiBreakpoints.usesSideNav(width)`），手机竖屏 / 窄窗保留底部栏。
两者共用同一份 `MiGlassNavItem`、`selectedIndex` 与 `onTap`，选中反馈与交互
语义完全一致；玻璃配方、动效曲线复用底部栏 token，仅运动轴换向。

**两种形态**：

| 形态 | 判定 | 栏宽 | 条目排布 |
|------|------|------|----------|
| 窄栏（默认） | 容器宽 > 600 | 95.4dp（度量换算） | 图标在上、小字在下 |
| **展开栏**（`expanded: true`） | 容器宽 ≥ 1024（`usesExpandedRail`） | **176dp**（推导值） | 图标在左、标签在右 |

展开栏是**桌面档的常驻侧栏**，宽度按标签实际字号（`navLabel` 10.5dp）反推：
`2×内缩 18 + 图标 24 + 间距 12 + 标签 + 2×栏内边距 6.6` —— 2 字标签 106、
6 字 148、8 字 169，取 **176** 留一档余量。平板竖屏仍走窄栏 —— 展开栏 +
留白占 768 宽的 26%，不划算。两种形态的纵向节奏（条目高 49.3、间距 8、
栏体圆角与胶囊同心等距 6.6）与飞行动效逐帧同源。

> 首版按 240dp 推导时把标签当成 13.85dp（那是胶囊标签 `pillLabel` 的字号）
> 又翻倍留量 —— 实际展开态用 10.5dp，结果「首页」这类 2 字标签的选中胶囊
> **70% 是空白**。宽度该跟着内容走，不是跟着别人的栏走。

**规格**（详见 `MiGlassSideNavMetrics`）：条目高 49.3dp、条目间距 8dp；
FAB 挂于栏尾下方、栏体不为其让位。侧栏几何为底部栏规格的纵向换算（推导值）。
内容列在侧栏列之外再让出 **24dp 分隔留白**（`contentSeparation`，推导值 ——
栏体是浮在页面底色上的玻璃面板、内容横幅又通栏满铺，相贴时没有呼吸感），
外壳与几何测试同源取 `contentInsetFor(expanded:)`。

> **形态切换建议直接替换子树、不做淡入淡出**：`Opacity` /
> `AnimatedSwitcher` 会对含 `BackdropFilter` 的子树引入 saveLayer，
> 切换期间磨砂会整段消失。

<img src="doc/preview/nav_side_light.png" width="150" alt="浅色侧边导航栏" /> <img src="doc/preview/nav_side_dark.png" width="150" alt="深色侧边导航栏" /> <img src="doc/preview/adaptive_desktop.png" width="300" alt="桌面展开侧栏" />

### 胶囊分类标签行（MiPillTabBar）

横向分类标签行，选中项为磨砂玻璃胶囊（透镜），支持出血滚动；适合吸顶
分类切换场景（滚动内容可从半透明胶囊后方经过）。

**规格**（详见 `MiPillTabMetrics`）：胶囊 87.6×39.9dp、胶囊间距 /
两端留白 11.9dp、标签 13.85dp Medium；磨砂膜与填充配方见
`MiPillTabPalette` 与 `MiTransparencyTokens`。

**宽度两档**（`itemWidthMode`）：默认 `fixed`（度量定宽，行为逐像素不变）；
`MiPillItemWidth.adaptive` 按标签文字自然宽取
`clamp(文字宽 + 2×16, 87.6, 175.2)`（上限内缩均为**推导值**），超出上限以
省略号截断，填充 / 磨砂裁形 / 内缘亮边三遍对齐同一宽序列。

**压内容膜带**（`overContent: true`）：胶囊行垫一层**行区限定**的玻璃膜带
（**推导值**：羽化高 8dp，与头部磨砂羽化收尾同一语言）——膜只覆盖胶囊行
那一段、上下缘羽化，行外与胶囊间隙不垫；胶囊填充两态同值。

<img src="doc/preview/pill_light.png" width="360" alt="浅色胶囊分类标签行" /> <img src="doc/preview/pill_dark.png" width="360" alt="深色胶囊分类标签行" />

### 胶囊按钮（MiButton）

胶囊形按钮，三种形态（主 / 次级 / 文本）、两档尺寸（常规 / 大号）；宽度随
内容自适应。

**规格**（详见 `MiButtonMetrics`）：常规档高 28.3dp stadium、左右内边距
17dp、标签 13dp Medium；主按钮填充 `MiColors.accent`（#4980F7，明暗同色）。
`onPressed` 为 `null` 或 `enabled: false` 时进入禁用态（两者解耦：临时禁用
不必丢回调）。

- **内容**：`label`（纯文案）与 `child`（任意内容，文字继承标签样式）二选一；
  `icon` 给前置图标，按 16dp 定尺、与文案间隔 6dp。`minWidth` 只在调用方
  显式给出时施加 —— 本库按钮默认完全随内容收缩。
- **形态**：`filled` 强调填充 + 白字；`tonal` 表面灰填充（推导）；
  `text` 无填充 + 强调色标签。禁用时文本形态保持透明、只降墨色。
- **大号档**：高 40dp、内边距 20dp、标签 15dp —— **参考实现值**（对齐
  flutter_miuix `MiuixButtonDefaults.minHeight`），本库无对应素材。

<img src="doc/preview/button_light.png" width="360" alt="浅色胶囊按钮三态" /> <img src="doc/preview/button_dark.png" width="360" alt="深色胶囊按钮三态" />

### 浮动操作按钮（MiFloatingActionButton）

悬浮在内容之上的**正圆主行动按钮**（新建 / 发起 / 快捷动作）。几何与投影为
**参考实现值**（`MiFloatingActionButtonMetrics`：最小边长 60dp、投影
blur 4 / 下偏 2，对齐上游 `MiuixFloatingActionButtonDefaults.shadowElevation`）；
填充默认取素材度量的预留空位绿（`MiColors.fabGreenFor`，暗 #25BF43 /
浅 #66CB61），可传 `color` 覆盖。

```dart
MiFloatingActionButton(
  onPressed: _compose,
  child: const Icon(Icons.add),
)
```

* **填充即按压视觉**：按压换 `dialogPressedFill` 预合成压色（与弹框按钮同一
  配方 —— 叠色只压填充、不碰内容，不引 saveLayer）；悬停叠色 / Tab 焦点环 /
  Enter-Space 由 `MiPressable` 一次给齐；`onPressed == null` 或
  `enabled: false` 即禁用。
* **投影走 `MiSquircleShadowPainter`**（形状投影，不是 `BoxShadow` 的
  elevation 语义）：放进含磨砂的页面不影响下层 `BackdropFilter`；投影色复用
  `MiTransparencyTokens.panelShadow`（黑 @0.12，与悬浮工具栏同一档），不为
  新件另开 alpha。`showShadow: false` 可关。
* **边长由父级约束决定**：更紧的父级约束优先，否则至少 60dp —— 底栏 / 侧栏的
  槽位圆钮（`MiGlassNavFab`）就是这枚组件，直径取栏高度量 55.4dp、
  `showShadow: false`（素材实测：圆钮是玻璃栏体的一部分，不叠投影）。

### 纵向动作条目（MiActionEntry / MiActionEntryRow）

底部菜单格「图标在上、文字在下」的等分横排条目（目录 / 夜间 / 设置 /
更多这类「点了就执行动作」的菜单项）；与 `MiGlassNavBar` 的 tab 条目
（导航选中态语义）分工不同，本件无选中态概念。

**规格**（详见 `MiActionEntryMetrics`）：22dp 图标 + 3dp 间隙 +
`MiTypography.navLabel` 文字（10.5dp Medium）；行高默认 56dp，等分
排布（`MiActionEntryRow` 用 `Expanded` 每格同宽）。

```dart
MiActionEntryRow(entries: [
  MiActionEntry(icon: Icons.menu_book_outlined, label: '目录', onPressed: openToc),
  MiActionEntry(
    icon: nightOn ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
    label: '夜间',
    active: nightOn,          // 高亮态：图标与文字走强调色
    onPressed: toggleNight,
  ),
  MiActionEntry(icon: Icons.tune, label: '设置', onPressed: openSettings),
])
```

- **按压 = 整格淡出 0.55**（瞬时，MReader 自拼件口径）；**禁用**
  （`onPressed == null`）降透明至全库禁用档 ≈38%，不消失、不响应；
- 三态（按压 / 悬停叠色 / 键盘焦点环 + Enter / Space 激活）收编自
  `MiPressable`，组件内不手写按压逻辑；淡出经 `IconTheme` /
  `DefaultTextStyle` 下发（不引 saveLayer，磨砂子树约束见库约定）；
- 明暗走 `MiTheme`；高亮色取 `MiTheme.accentOf`（品牌色可注入）。

### 搜索栏（MiSearchBar / MiSearchCancelButton）

圆角搜索栏，两态：

- **静态展示态**：放大镜 + 占位文字，可点按；
- **输入态**（`editable: true`）：真实 `TextField`，支持 `controller` /
  `focusNode` / `onChanged` / `onSubmitted` 等标准输入参数。

**规格**（详见 `MiSearchBarMetrics` / `MiSearchCancelMetrics`）：栏高 44.1dp、
图标 17.8dp、图标与文字间距 12dp、正文 16.5dp；取消钮直径 44.1dp（等于
栏高）。磨砂与填充同导航栏透明体系。

搜索态配套的布局行为（取消钮淡入、让位、光标闪烁）见「搜索态」一节。

### 大标题折叠顶部导航栏（MiTopBar)

滚动联动的顶栏，两种标题形态与可选头部区：

- **大标题折叠**：大标题随内容滚动上移并沿独立曲线淡出，紧凑标题在
  高度约 20dp 处淡入衔接，两段不重叠；标题基线以 `Baseline` 锚定，
  垂直落点不随字体族漂移；**滚动接线默认自动**：外层包
  `MiScrollBinder` 后 `scrollOffset` 不用传（见「滚动接线」），显式
  传值则压过作用域；
- **头部区内嵌**（可选）：传 `searchHint` / `tabs` 等数据参数，顶栏内部
  产出 `MiSearchBar` / `MiPillTabBar` 并统一解析明暗配方；需要自定义时
  可用同名插槽 `searchBar` / `tabBar` / `header` 替换（与数据参数互斥，
  构造期校验）；
- **搜索态**（`searchActive` / `onSearchCancel`）：内置搜索栏切换为输入态，
  右侧淡入取消钮、胶囊标签淡出并退出排版；
- **材质开关**：`showBlur`（顶部磨砂）与 `showSurface`（顶部压色）独立控制；
- **命名配方档**：`palette` 可选（null = 按明暗取 `MiTopBarPalette.of`）；
  传 `MiTopBarPalette.transparentFor(mode)` 即**透明顶栏档**（推导）——
  零叠色，配合 `showBlur: false`（σ=0）与常亮内缘亮边，阅读页
  这类「叠在任意内容上、靠亮边读分隔」的顶栏一行切到该形态；
- **磨砂曲线公开**：`MiTopBar.headerBlurBands(palette, extent: …)` 是「有
  头部区」形态的**权威渐进曲线**（公开 API）—— 宿主自拼浮动头部（如书架
  首页）与顶栏消费同一条曲线，不抄第二份事实源；
- **宽屏收敛**（三个参数，手机档传默认值逐像素不变）：
  - `headerTopInset` —— 头部区顶部让位。桌面传 **24**（`desktopHeaderTopInset`，
    推导值：窗口没有状态栏，留度量 56 会悬出一条空带）；
  - `searchBarMaxWidth` —— 搜索栏限宽。桌面传 **520**（推导值：1120dp 列上一条
    满宽搜索框难用也不像桌面应用，右侧留给动作区）；
  - `actions` —— 搜索栏右侧的动作区（按钮 / 图标一排，右对齐到 `headerInset`）。
    随搜索转场淡出并退出排版（同胶囊行动画契约）；`Opacity` 只包**无磨砂**的
    动作件，磨砂子树进这层会让 backdrop 变空。
- **`sigmaScale`（滚动降 σ）** —— 磨砂 σ 缩放系数，默认 1.0（度量材质）。
  滚动中 backdrop 每帧重算是最贵的一块，宿主可**随速度逐帧**压低（如 0.6…1.0
  连续映射，demo 的 `_ScrollSigma`）：σ 与高斯成本近似线性，运动掩蔽下视觉
  几乎无差，GPU 省近半。**不要用布尔开关硬切**（停顿瞬间「突然变糊」很扎眼，
  实机反馈）；两套磨砂曲线的 σ 各自走 `MiFilterCache` 缓存、跨帧复用。

**规格**（详见 `MiTopBarMetrics`）：紧凑标题 18.0dp Medium（居中）、
大标题 31.83dp Medium；内容首行顶缘分两档 —— 卡片类 `contentTopInset`
183dp、搜索栏类 `searchBarTopInset` 168.5dp；返回圆钮直径 44.1dp
（`showBack: true` 显示，`onBack` 决定可点性）。

**磨砂材质**按是否有头部分两种形态（两层都铺在「材质盒 + 底缘羽化
14dp」的绘制盒上，`MiGradientBlurProfile.edgeFeather`，Telegram iOS 26
风格边缘配方）：

- 无头部区（纯标题 / 纯材质）：**渐进磨砂** —— σ 自栏顶 5.37dp 向下衰减，
  在绘制盒底归零（曲线标称跨度 119dp，按盒高等比拉伸）；
- 有头部区（搜索栏 + 标签行）：**渐进磨砂（头部区曲线）** —— σ 自栏顶
  平台段 5.5dp 向下线性衰减，胶囊行底之后约 6dp 羽化收尾（曲线标称跨度
  158dp，按盒高等比拉伸）。原始素材拟合为 8.5dp；与用户提供的 HyperOS
  参考图对照后，为避免背景内容糊成色块，将强度按 0.647 比例回调，范围与压色不变。

磨砂之上另有一层**压色**（`showSurface`，轻透色罩）：亮 = 页底色、深 =
纯黑，α 峰值 0.86 / 0.88 → 52% 处 0.68 / 0.70 → 80% 处 0.24 / 0.26 →
盒底 0，**全段半透明、绝不实底**（Telegram iOS 26 风格指南配方，外部真机
验证作交叉参考；旧口径的 HyperOS 深色实心 1.0 平台段已废止）。磨砂负责
「糊」、压色负责「遮」，两者都在盒底之下再向下羽化 14dp，内容穿过栏底时
读不出交界。

Flutter 无位置相关模糊，渐进曲线以**分段定 σ 阶梯**实现（相邻段 σ 比
≤ 1.5、段高 ≤ 17dp，视觉无台阶）；高度以 `bar.occupiedHeight(context)`
对外声明，供滚动内容让位。

**玻璃零件**（搜索栏 / 未选胶囊）另有自身的透明模糊（σ 9.0dp）与
**内缘亮边**（「边缘逐渐变亮」的受光边）；亮边不是常驻描边 ——
**内容靠近顶栏一定程度才亮**（实测触发距离 ≈20dp），顶栏按滚动位移
下发 `rimProgress`（`MiTopBarMetrics.rimFadeDistance`），静止且内容较远时
亮边 = 0。

下图每格分别为：纯材质形态、顶层页（首行搜索栏）、次级页（返回钮 + 卡片）、
滚动折叠中（紧凑标题浮现）：

<img src="doc/preview/top_bar_light.png" width="200" alt="浅色顶栏四态" /> <img src="doc/preview/top_bar_dark.png" width="200" alt="深色顶栏四态" />

### 顶部渐进模糊（MiGradientBlur）

「内容顶部被磨开、越往下越清晰」的渐进模糊层，可独立挂载于任意滚动内容，
不依赖顶栏：

```dart
Stack(children: [
  ListView(children: [...]),
  Positioned(
    top: 0, left: 0, right: 0,
    // 120dp 作用区 + 底缘 14dp 羽化（绘制溢出），σ5.37 衰减至 0
    child: MiGradientBlur(height: 120),
  ),
]);
```

曲线形状固定、作用区高度随 `height` 等比伸缩，并在「height + 底缘羽化
14dp」处归零（`MiGradientBlurProfile.edgeFeather`；布局盒仍是 `height`，
羽化带向下绘制溢出），区底无硬边。上层若有
不透明压色，可传 `opaqueScrimBottom` + `underSurface: true` 跳过被完全
遮住的段落以节省渲染（⚠️ 内置配方已全部去实底、均为半透明，此优化当前
只对宿主自叠的不透明压色生效）。`MiTopBar(showBlur: true)`
内部即复用本组件，曲线与几何同源。

**`sigmaScale`（滚动降 σ，推导值）**：σ 缩放系数，默认 1.0 = 度量材质。
传 < 1（如 0.6）可等比压低**运动中**每段的 σ —— 曲线形状（段位 / 段高）
不变、只改强度，σ 与高斯成本近似线性。实现上有两条省帧护栏：σ 缩放
**量化到 0.05 档**（`MiFilterCache` 以 σ 为键，连续值会每帧新建 native
filter）；快速运动（scale ≤ 0.8）时 9 段阶梯**合并成 3 段**（运动掩蔽下
不可辨），停下自动恢复。宿主建议按**滚动速度逐帧映射**（参考 demo 的
`_ScrollSigma`），实时渐变、不在停顿瞬间跳变。

### 主题卡片（MiThemeCard）

竖向预览卡片：上部预览图（定比 259:472、圆角 12.9dp）、下部单行标题
（13.85dp Medium，较图左缘内缩 8.8dp，与区块标题同列起排）。

**悬停快捷操作**（`quickActions`，桌面）：非空时指针悬停会让预览图**底部**
滑出一条操作条（黑 @45% 底，`MiTransparencyTokens.cardQuickActionsScrim`），
移出后滑回。静止态**零像素变化**（结构恒定，黄金图不受影响）；滑入用
`AnimatedSlide`（Transform，**不引 saveLayer**），不用 `Opacity`。操作条按钮
的点按不冒泡到卡片的 `onTap`。手机档不传（触屏无悬停语义）。

<img src="doc/preview/card_light.png" width="360" alt="浅色主题卡片" /> <img src="doc/preview/card_dark.png" width="360" alt="深色主题卡片" />

### 设置行组（MiSettingsCard / MiSettingsRow / MiSettingsTile）

设置页 / 书架信息行的成套零件：分组卡片（squircle 裁形的表面层）内铺
若干行 —— 前导图标块（38dp 彩色圆角方块）+ 主文案（16dp）+ 可选副标题
（13dp）+ 可选右侧值文 / 自定义尾部（如开关）+ chevron（11.7×21.3 墨盒，
前进箭头 = 返回箭头水平镜像）。

- **按压 = 整行满铺高亮带**（方角、随卡片圆角裁切，120ms easeOut 淡入出；
  亮 #E7E7E7 / 暗 #3A3A3A）；按压状态机 / 悬停叠色 / 键盘焦点环三态由
  `MiPressable` 统一提供，行内不手写按压逻辑；
- **chevron 契约**：可点且无 `trailing` 时显示；`onTap == null` 为纯展示行
  （无按压 / 悬停 / 焦点，无 chevron）；
- 度量与配方在 `MiSettingsMetrics` / `MiSettingsPalette`（当前为推导值，
  升级为度量后原位替换）；明暗走 `MiTheme`。

### 弹框（MiDialog）

遮罩 + 卡片一体的模态弹框，明暗双模式；支持三档位置、两种形态（横排按钮 /
纵向操作列表）、三种按钮形态、按压动效，卡片高度随正文行数自适应并**受屏内
高度上限约束**（超出可用高时 clamp，正文 / 列表区转内部滚动，不再顶出屏幕）。

**规格**（详见 `MiDialogMetrics`）：卡片宽 369.2dp、圆角 49.3dp、底缘距屏
32.9dp；标题 18.0dp、正文 15.9dp（行距 23.2dp、内容内缩 28dp）；按钮高
49.9dp、圆角 15.0dp、行内缩 24.2dp、按钮间距 12.6dp；标题 / 正文 / 按钮
标签的垂直落点以 `Baseline` 锚定，跨字体稳定。

```dart
MiDialog(
  position: MiDialogPosition.bottom,   // top / center / bottom（默认 bottom）
  title: '删除联系人',
  message: '确定从本地和云端同时删除"方太安装师傅"吗？',
  messageAlign: TextAlign.start,       // 默认居中
  actions: [
    MiDialogAction(label: '取消', onPressed: close),
    MiDialogAction(
      label: '删除',
      style: MiDialogActionStyle.destructive,   // neutral / filled / destructive
      onPressed: close,
    ),
  ],
  onScrimTap: close,
);
```

- **位置**（`MiDialogPosition`）：`bottom`（默认）/ `top`（让开安全区）/
  `center`；
- **按钮形态**（`MiDialogActionStyle`）：`neutral`（中性填充）/ `filled`
  （强调填充 + 白字）/ `destructive`（中性填充 + 红字）；
- **遮罩**：亮色黑 @0.20 / 暗色黑 @0.60，点按触发 `onScrimTap`，由宿主
  决定收起；
- **按压动效**：按下时填充叠按压色（亮色压暗 / 暗色提亮，@0.12），标签
  不变、不缩放，150ms `easeOutQuad` 过渡，松开回弹。

**命令式用法**（免 Stack 挂浮层 + 显隐状态样板）：

```dart
final i = await showMiDialog(
  context,
  dialog: MiDialog(title: '删除联系人', message: '…', actions: [...]),
);
// i = 被点按钮（actions 下标）或列表项（items 下标）；
// null = 点遮罩 / 系统返回键关闭。原 onPressed 回调仍会执行。
```

挂根导航器（`showDialog` 同口径）、零转场时长（`MiDialog` 自身无进场
动画，与声明式出现方式一致）；声明式手挂 `MiDialog` 仍支持 —— 需要跨帧
共享显隐状态或与页面同帧截图时用那种。

**宽屏档**（容器宽 ≥ 1024，`MiDialogMetrics.isWide`）：卡片改为**居中窄卡** ——
限宽 **440dp**、圆角 **16**、`position` 只在手机档生效。两者都是**推导值**
（正文行长 ~40 字的可读上限；居中卡通行圆角 —— 手机的 49.3 圆角是「贴底
圆角卡」的度量，居中形态没有这条语义）。正文行数按**实际卡宽**排版，窄容器
里卡片收到可用宽内、不溢出。

静止态（左「删除联系人」/ 右「删除1项资源」两种内容形态）与按压态（右列）：

<img src="doc/preview/dialog_bottom_dark.png" width="200" alt="深色弹框" /> <img src="doc/preview/dialog_bottom_light.png" width="200" alt="浅色弹框" /> <img src="doc/preview/dialog_bottom_filled_dark.png" width="200" alt="深色弹框（主按钮）" /> <img src="doc/preview/dialog_pressed_dark.png" width="200" alt="深色弹框（主按钮按压态）" />

三档位置：

<img src="doc/preview/dialog_top_dark.png" width="200" alt="深色顶部弹框" /> <img src="doc/preview/dialog_top_light.png" width="200" alt="浅色顶部弹框" /> <img src="doc/preview/dialog_center_dark.png" width="200" alt="深色居中弹框" /> <img src="doc/preview/dialog_center_light.png" width="200" alt="浅色居中弹框" />

**纵向操作列表形态**（`MiDialogLayout.list`，下游「长按图书 → 操作面板」
场景）：每项 = 可选前导图标（22dp）+ 主文案 + 可选副标题，项间 1dp 分隔线、
危险项整行红字；标题左对齐最多两行；可与 `actions`（如「取消」）同用，按钮行
恒钉卡底。列表几何**无参考素材、全部为推导值**（取值口径见 `MiDialogListMetrics`
类注释），配色沿用 `MiDialogPalette`（分隔线为 onSurface @0.08 推导值）。

```dart
MiDialog(
  layout: MiDialogLayout.list,
  title: '图书操作：《置身事内：中国政府与经济发展》',  // 左对齐，最多两行
  items: [
    MiDialogItem(
      label: '收藏到书架',
      icon: Icon(Icons.star_outline, size: 22),          // 可选；随行墨色 / 危险色
      onPressed: close,
    ),
    MiDialogItem(
      label: '下载到本地',
      subtitle: '离线阅读，Wi-Fi 下自动更新',            // 可选
      icon: Icon(Icons.download_outlined, size: 22),
      onPressed: close,
    ),
    MiDialogItem(
      label: '删除',
      subtitle: '从书架移除并删除本地文件',
      destructive: true,                                // 整行（含图标）红字
      icon: Icon(Icons.delete_outline, size: 22),
      onPressed: close,
    ),
  ],
  actions: [MiDialogAction(label: '取消', onPressed: close)],
  onScrimTap: close,
);
```

<img src="doc/preview/dialog_list_dark.png" width="200" alt="深色操作列表弹框" /> <img src="doc/preview/dialog_list_light.png" width="200" alt="浅色操作列表弹框" />

### 弹出面板（MiPullUpPanel）

从触发按钮**弹起并长高**的模态面板（参考 HyperOS 拨号键盘唤起录屏，含
0.25× 慢速浅色段逐帧复核）：点按右下圆钮后，面板从按钮**等比放大**到
终态（弹簧 ~0.53s、~1.3% 过冲，拟合 stiffness 260 / damping 26，**全程
不淡入** —— 逐点透明度反解 q≡1），贴在底部导航栏之上；收起时沿同一路径
**反向缩回按钮**（临界阻尼弹簧 ~0.19s，拟合 530/46）+ **淡出 = 回收进度**
（慢速素材 42ms 处几何 0.82 / 透明 0.84），收口后回调 `onDismissed` 由宿主
移除。缩放原点逐帧拟合素材（横向恒定于终态右缘 −20.9dp、纵向从按钮圆心
扫到屏底 −2×90dp —— 后者正是面板「向上长」的观感来源，残差 ≤11dp）。
面板外**不压暗**（度量：面板外页底像素不变），面板外点按触发收回。**高度
与内容完全自定义**：内容在终态尺寸下排版、随面板一起缩放（过程中不重排版）。
触发按钮的**震动反馈**属按钮自身（demo 圆钮已接 `HapticFeedback.lightImpact()`），
面板不代发；demo 圆钮展开时同步**交叉淡变**（绿⇄暗 #131313 / 白 #FBFBFB，
点阵白⇄黑，均为度量）。

**规格**（详见 `MiPullUpPanelMetrics`）：宽 = 屏宽 − 2×24dp、圆角 33dp、
底距屏底 90dp、轻投影（浅色度量拟合：黑 @0.12 / blur 14 / 下偏 4；暗色黑底
不可分辨）（几何均为度量）；表面暗 #2C2C2C / 亮 #FFFFFF（两段素材分别实测）；
起点尺寸 = 触发按钮直径（默认 54.1dp 度量）、锚点默认取素材按钮位（推导，
调用方应传真实按钮圆心的全局坐标）；宽屏档（≥1024）限宽 440（推导，沿用
弹框宽屏口径）。

```dart
final panelController = MiPullUpPanelController();

MiPullUpPanel(
  height: 240,                       // 自定义长高（null = 内容自适应）
  anchorPoint: fabCenter,            // 触发按钮圆心（全局坐标）
  themeMode: mode,
  controller: panelController,       // 可编程收起（可选）
  onDismissed: close,                // 收回动画收口后移除
  child: MyPanelContent(),           // 任意内容（终态尺寸下排版）
);
// 面板外点按 / panelController.dismiss() 都会播收回动画后回调 onDismissed
```

<img src="doc/preview/panel_dark.png" width="200" alt="深色弹出面板" /> <img src="doc/preview/panel_light.png" width="200" alt="浅色弹出面板" />

### 锚定菜单（MiMenu）

贴着触发件弹出的小面板菜单，用于「排序方式 / 分享到 / 更多操作」这类**就地
选择**：触发件本身不被接管 —— `MiMenu` 只包住任意 `child` 量它的盒子做锚点，
点按仍由 `child` 自己处理（通常是 `controller.toggle`），因此同一条
`MiSettingsRow` 既是展示行也是菜单入口。

**定位**：右缘与锚点右缘对齐、下方优先（间距 8dp）；下方放不下时翻到上方，
上下都不行则取空间大的一侧并在宿主内夹紧（`MiMenuMetrics.panelOffset`，
纯函数可单测）。

**三种内容形态**：单选（`selected` → 强调色 + 右侧勾号）、级联
（`children` 非空 → 面板内切到第二级，首行是**同名返回行**带左向箭头）、
多分组（`MiMenuGroup` 之间画分隔线，`enabled: false` 的整组照常占位、墨色
降档、不响应点按）。选中回调给 `MiMenuSelection`（`item` + 从根到叶的 `path`），
默认选完自动收起（`collapseOnSelect: false` 可留开做连续操作）。

```dart
final sort = MiMenuController();

MiMenu(
  controller: sort,
  themeMode: mode,
  groups: [
    MiMenuGroup([
      MiMenuItem(label: '默认', selected: index == 0, value: 0),
      MiMenuItem(label: '修改时间', selected: index == 2, value: 2),
    ]),
    MiMenuGroup([MiMenuItem(label: '删除', value: 'del')], enabled: false),
  ],
  onSelected: (s) => setState(() => index = s.item.value! as int),
  onDismissed: () {},                 // 收起动画收口后才回调
  child: MiSettingsRow(
    label: '排序方式',
    value: labels[index],
    trailing: MiMenuArrow(color: sub),  // 可换上下双箭头 / 任意 widget
    onTap: sort.toggle,
  ),
);
```

**菜单行可以单用**：面板里那一行是公开的 `MiMenuItemRow`（前导 + 主 / 副文案 +
行尾装饰），不带锚定 / 遮罩也能铺进自己的选项列表或对话框：

```dart
Column(
  crossAxisAlignment: CrossAxisAlignment.stretch,
  children: [
    MiMenuItemRow(label: '名称', subtitle: '按名称排序', onTap: () {}),
    MiMenuItemRow(label: '大小', selected: true, onTap: () {}),
    MiMenuItemRow(label: '分享到', hasChildren: true, onTap: () {}),
    MiMenuItemRow(label: '删除', enabled: false),
  ],
);
```

行尾装饰由状态推导，优先级 `selected`（勾号）> `showBackArrow`（左箭头，
级联回退）> `hasChildren`（右箭头，级联触发器）；上下内边距**全行统一
20dp**（参考实现分首末 20 / 中间 12 两档，本库不跟 —— 两档会让整列间距
上疏下紧）；装饰**不参与行高** —— 20dp 的勾号若参与会把
15.9dp 的文案行撑高 4.1dp（就是菜单行距那条 issue）。`MiDropdownImpl` 是它与
参考实现 `MiuixDropdownImpl` 同位名的别名，新代码请用 `MiMenuItemRow`。

**动效**：0.15 → 1 缩放（原点钉在锚点那一侧的角上，视觉上从行边「长出来」）
+ 高度单向揭示（`MiMenuRevealClipper`，同时裁出 squircle 圆角）+ 200ms 淡入；
位移走 ζ 0.82 弹簧（≈0.3s 收敛），**退出不反向播同一条曲线** —— 淡出 150ms
单独计时（进入曲线反向播会把「快起慢停」翻成「慢起快停」）。遮罩随进度取
参考实现的窗口压暗（亮 0.30 / 暗 0.60，`enableScrim: false` 可关）。

**层级切换**：整层（含各自的滚动体）做 0.95 → 1 + 淡换，两层在同一个顶对齐
Stack 里就地换内容；两层行数不同时（如 3 行 → 4 行）面板的宽 / 高按同一
200ms 跟随内容过渡，不再「先跳到最大再落定」—— 这是 Compose 原版
`AnimatedContent` 的 `SizeTransform` 语义（Flutter 移植版用 `AnimatedSwitcher`，
不管尺寸）。返回行照抄父项整行（含副文），两层才能按行对齐。

**接线**：面板经 `MiPopup` 注册到最近 `MiPopupHost`（z 序 = 注册序，不扰动
页面栈），点遮罩 / 系统返回都收起，收口后才回调 `onDismissed`；没有宿主时
就地渲染，与库内其他浮层同一口径。

**规格**（详见 `MiMenuMetrics`）：面板圆角 16dp、宽 200–288dp、最小高 50dp、
离锚点 8dp；行左右内距 20dp、行上下留白 **20dp（全行统一）**、图标格 26dp / 间距
12dp、勾号 20dp、级联箭头 10×16dp、分隔线 1.5dp（内缩 20、上下 4dp）。**行高
只由文案块决定** —— 勾号 / 箭头只占宽度、按行中线居中绘制，不参与行高计算
（否则选中行会比普通行高 4.1dp，相邻中心距各多 2dp）；行高恒为
`2 × 20 + 15.9 = 55.9dp`，相邻行中心距处处相等。几何与
动效均为 `flutter_miuix` 的**参考实现值**（本库无菜单素材，行内边距统一档为
按观感的**设计决定**）；配色不新造色值 ——
表面 = 弹框表面档（暗 #242424 / 亮 #FFFFFF）、选中 = 品牌强调色、副文 = 设置行
同档 55%、按压叠色与分隔线取自既有 token（见 `MiMenuPalette`）。

<img src="doc/preview/menu_light.png" width="200" alt="浅色单选菜单" /> <img src="doc/preview/menu_dark.png" width="200" alt="深色单选菜单" /> <img src="doc/preview/menu_cascade_dark.png" width="200" alt="深色级联二级菜单" />

### 弹层与轻提示（MiPopupHost / MiSnackbar）

弹层走**单点渲染层**：`MiPopupHost` 包住页面（demo 包在路由内容外），
`MiPopup` / `MiDialog` / `MiSnackbar` 向最近宿主注册 —— 弹层间 z 序 =
注册序（后开在上）、不扰动页面栈（Stack 中插会让后续子树重建、滚动位置
归零）。**无宿主时就地渲染**（既有用法与黄金图零变化）。`MiPullUpPanel`
刻意不入宿主 —— 它的绘制位契约是「导航栏之下」（圆钮要压在面板角上）。

```dart
// 应用根：MiPopupHost(child: 路由内容)
// 任意页内：
MiSnackbar.show(context, message: '已添加到收藏', actionLabel: '撤销',
    onAction: () { /* … */ });   // 2.5s 自动收起；新消息顶旧条
```

`MiSnackbar` 几何与时序全为推导值（`MiSnackbarMetrics` 注明口径），
配色不新造色值（表面 = 弹出面板同值、墨色 = 弹框标题墨色、动作 = 强调色）。

### 底部弹窗与悬浮工具栏（MiBottomSheet / MiFloatingToolbar）

**`MiBottomSheet`**：贴底滑入的模态抽屉 —— 只圆上两角、带拖拽手柄，声明式
显隐（`show` 唯一开关），经 `MiPopupHost` 渲染（`MiDialog` 同一宿主，z 序 =
注册序）。

```dart
MiBottomSheet(
  show: _sheet,
  title: '选择操作',
  onDismissRequest: () => setState(() => _sheet = false), // 遮罩点按 / 下拉到位
  onDismissed: () {},                                   // 滑出收口后才回调
  child: MyActions(),
);
```

- **动效**：滑入 / 滑出同一条弹簧（ζ ≈ 0.9、≈0.38s 收敛、过冲 ~0.15%）；
  位移按**自身高度**做比例平移（`FractionalTranslation`，短抽屉与长抽屉观感
  一致，且不跑布局）。滑出**收口后**才回调 `onDismissed` 并注销弹层 —— 不
  提前自毁。
- **下拉**：手柄是唯一拖拽把手（内容区留给内部滚动，整面拖会与滚动抢手势）。
  速度 > 800dp/s 或位移 > 150dp 触发 `onDismissRequest`；上拉受阻尼（抽屉已
  贴底），禁用下拉时下拉也只是阻尼回弹。
- **几何**：圆角 28、左右内缩 24、手柄 45×4（承托区 24）、标题行上下 6 / 12；
  宽屏限宽 **640** 居中。**数值取自 `flutter_miuix` 的参考实现（源自 HyperOS
  组件规格），本库无抽屉素材** —— `MiBottomSheetMetrics` 逐项标注「参考实现
  值」，素材到位后复核。
- **配色**：不新造色值 —— 表面 = 系统浮层表面档（暗 #2C2C2C / 亮 #FFFFFF，
  与弹出面板、Snackbar 同源）、标题墨色 = 弹框标题、遮罩 = 弹框遮罩档（随
  滑入进度淡入）、手柄 = onSurface @0.20（按压 @0.35）。

**`MiFloatingToolbar`**：浮在内容之上的胶囊容器，**只做容器**（横 / 纵由
`child` 自定），外留白 12 / 8、圆角 50（半径大于半高时按胶囊画真半圆端头）、
投影几何**固定**（blur 10 / 零偏移，`showShadow` 只决定画不画）、可选 0.75dp
描边。容器带 opaque 命中行为：点空白处不穿透到背后内容，内部按钮仍正常胜出。
投影走 squircle 路径投影（`MaskFilter.blur`）而非 elevation 语义，也不引
saveLayer —— 放在含磨砂的页面里不影响下层 `BackdropFilter`。

### 复选框（MiCheckbox）

⌀26 圆底 + 勾号，三态：`true` 开 / `false` 关 / `null` **半选**。

```dart
MiCheckbox(
  value: _agreed,                              // null = 半选
  onChanged: (v) => setState(() => _agreed = v), // 回调恒给确定态
);
```

- **连续变形**：开态勾号先淡入（150ms）再沿路径划开（trim 300ms、区间
  0.186…0.803）；半选是同一套路径点收拢成横杠（200ms）—— 三态之间没有跳变。
- **点按语义**：`false → true → false`，半选 `null → true`（点一下即全选），
  因此 `onChanged` 入参是 `bool` 而非 `bool?`。
- **反馈**：按压 = 圆底叠按压色（与弹框按钮同一配方 12% / 150ms，**不缩放**）；
  悬停叠色与键盘焦点环走 `MiPressable`；禁用（`onChanged` 为 null）= 降透明
  `MiDimens.disabledOpacity`（与开关 / 滑条同档）。
- **不发震动**：勾选是否震属业务语义，由调用方在 `onChanged` 里自行
  `HapticFeedback`（与 `MiPullUpPanel` 不代发触感同一口径）。
- **配色**：选中 = `MiColors.accent` + 白勾；未选 = onSurface @12%
  （`MiTransparencyTokens.controlOffFillFor`，与开关关闭轨**同一档** —— 两件
  并排时未选态墨量必须一致）。**几何取自 `flutter_miuix` 参考实现**（⌀26、
  视口 23 的路径点、笔画 9%），本库无复选框素材，`MiCheckboxMetrics` 已标注。

### 表单控件（推导档：MiSwitch / MiSlider / MiPreferenceTile）

触屏素材无开关 / 滑条 / 设置行样张 —— 几何与交互以**推导**为主
（`*_metrics.dart` 逐项标注：Material 3 同档尺寸 + Folme 弹簧 + 本库 token
配色），其中放大倍数、磁吸阈值、收敛弹簧取**参考实现值**（对齐 flutter_miuix
上游），素材到位后复核：

- **`MiSwitch`**：52×32 轨道 + ⌀26 白钮，切换 = 临界阻尼吸附弹簧
  （`miSpring(1.0, 0.35)`，无过冲）；`onChanged(null)` = 禁用（降 0.38 透明）。
  **点按与水平拖拽都能切换**：拖拽时钮体跟手（轨道色同步插值），松手越过
  行程中点即吸附到另一端、未越过则弹回；拖拽被父级手势抢占同样弹回。
  钮体在**按压 / 拖拽态放大 1.127**（参考实现值，来自 flutter_miuix 上游；
  触屏点按没有悬停叠色，这是它的按压视觉），松开回原尺寸。RTL 下钮体
  从右端起算、拖拽方向镜像。触感（`HapticFeedback`）不代发 —— 需要时
  在 `onChanged` 里自行触发（与 `MiPullUpPanel` / `MiCheckbox` 同口径）。
- **`MiSlider`**：4dp 轨道 + ⌀20 拇指，受控 `value/onChanged`。
  **拖拽跟手**（`globalToLocal` 坐标换算取值，不用 `details.delta` 累加 ——
  拖出边界会漂，flutter_miuix 同款回归教训）、**点按跳到落点**并由
  `settle` 弹簧（阻尼 0.96 / response 0.35s，参考实现值）收敛；宿主不接受
  该值时下一帧弹回宿主值。取舍量化两条：`divisions`（档数，含两端）按档
  吸附、`keyPoints` 在 `magnetThreshold`（全程 2%，参考实现值）内磁吸；
  关键点给出即画在轨道上，越过的点换选中色；`reverseDirection` 反转方向，
  RTL 下自动再镜像。拇指在**按下 / 拖拽 / 悬停于拇指上时放大 1.127**
  （参考实现值，与 `MiSwitch` 同档），松手回原尺寸；`onChangeEnd` 只在
  「一次取值交互结束」时回调（拖拽松手 / 点按落点），触感同样不代发。
  键盘 ← / → 一格（全程 / 20，分档时按档步长）。
- **`MiPreferenceTile`**：设置行 = 前导图标 + 标题 / 副标题 + 尾随控件
  （放 `MiSwitch` / 箭头），行高与弹框列表行同源、按压同弹框 state layer。

三件都经 `MiPressable`：点按 / Enter / Space、悬停、Tab 焦点环齐备。

### 页面推入转场（MiCardPageRoute）

自右缘推入新页、前缘带大圆角，下层页同时左移视差并压暗 —— 用于「搜索页 /
详情页」这类推进一级的场景。用法与 `MaterialPageRoute` 一致：

```dart
Navigator.of(context).push(MiCardPageRoute<void>(
  builder: (_) => const SearchPage(),
));
```

**规格**（详见 `MiCardPageRouteMetrics`）：进入 220ms、退出 180ms；进入位置曲线
是实测拟合的 `easeOutCubic`，退出按「退出已过时间」另取一条 `easeOutCubic`
（把进入曲线直接反向播会变成慢起快停，返回时前半程画面几乎不动）；新页前缘
圆角 61.2dp；下层页左移 `0.25 × 页宽`（只平移、不缩放）；下层页压暗由 0 线性
升至黑 @0.55，退出时随视觉进度同步褪去。新页归位后不保留任何变换层与遮罩
（静止页零额外绘制）。

- **两种角色**：`buildTransitions` 同时处理「本页正在进入」与「本页被上层压住」。
  下层页的视差依赖下层路由同样为本类（`secondaryAnimation` 钩子）；下层是平台
  自带路由时仍有压暗，只是没有视差。
- **压暗以纯色填充实现**，不用 `Opacity` / `FadeTransition` —— 后者会给整页引入
  saveLayer，使下层 `BackdropFilter` 的 backdrop 变空、磨砂整段消失。

**宽屏档**（窗口 ≥ 1024，`MiCardPageRouteMetrics.isWide`）：换桌面通行的
「**4dp 抬起 + 同色幕布淡入**」，视觉时长 **220ms**、前缘圆角 ≤ 16 ——
手机档的「大圆角滑入 + 视差」在桌面读作「两个窗口叠在一起」。淡入同样
**不用 `Opacity`**：新页含磨砂顶栏，套 saveLayer 会让它自己的 backdrop 变空；
改在新页之上盖一层**页底色实色**（`ColoredBox`，普通绘制）做 alpha 1→0，
观感即「从页面底色里浮出来」。下层页不做视差、不压暗。视觉铺满整段 220ms
转场，不留「视觉已落定、路由仍在空转」的尾段 —— 旧实现把 220ms 压进 300ms
的前 73%，pop 时这段空转读作「点了返回，前 80ms 画面完全不动」。

<img src="doc/preview/push_transition_light.png" width="180" alt="浅色推入转场中" /> <img src="doc/preview/push_transition_dark.png" width="180" alt="深色推入转场中" /> <img src="doc/preview/search_page_dark.png" width="180" alt="落定后的搜索页头部" />

## 主题

明暗模式与品牌色在 **App 根部声明一次**，子树内所有组件跟随：

```dart
MaterialApp(
  home: MiTheme(
    data: const MiThemeData(
      mode: MiThemeMode.dark,          // 明暗（null = 跟随系统 Theme 亮度）
      accent: Color(0xFFE94F37),       // 品牌强调色（null = 度量蓝 #4980F7）
    ),
    child: const ReadingApp(),
  ),
);
```

优先级：**组件显式参数 > `MiTheme` 声明 > 兜底**（环境跟随型组件兜底
`Theme.of(context).brightness`，导航栏 / 胶囊行 / 按钮兜底深色 —— 即库
原有默认）。不包 `MiTheme` 时全库行为与旧版逐像素一致。

注入维度与影响面：

| 维度 | 影响面 |
|------|--------|
| `mode` | 全库组件的明暗配方 |
| `accent` | 主按钮填充、搜索输入光标、浅色模式焦点环 |
| `pageBackgroundLight` / `pageBackgroundDark` | 页底色口径（含 `MiCardPageRoute` 转场幕布） |

阅读器自身的主题维度（日间 / 夜间 / 羊皮纸 —— 独立于 App 明暗的第三
维度）不在本库范围内，由使用方在自己的组件层叠加。

「跟随系统」不是 `MiThemeMode` 的第三档：库这一层只有深 / 浅两套配方，
「跟随系统」是**偏好**，落进画面之前必须先换算成确定的明暗。示例应用的
做法见 `lib/demo/appearance.dart`（`DemoAppearance.resolve(platformBrightness)`）：
只有该档读平台亮度，显式档不随系统翻面；系统亮暗变化时宿主重建一次即可。

## 材质与透明体系

透明相关参数（模糊 σ、各级填充 / 叠色 alpha、玻璃膜、按压叠色）**只定义于**
`MiTransparencyTokens`，各组件 token 仅引用常量与自身几何；`withOpacity` /
`fromRGBO` / 带 alpha 的色值不允许出现在组件层，由
`test/transparency_config_test.dart` 扫描源码约束。

其中「玻璃膜」用于压在滚动内容上的零件（`overContent: true`）：垫在低调
填充之下，使零件在平坦页面上与普通填充无异、内容滚到其后方时才显出
磨砂玻璃质感，无需随滚动状态切换配方。**胶囊行为行区限定的渐变膜带**
（只覆胶囊行那一段、上下缘羽化，行外与间隙不垫；不再逐胶囊预合成）；
搜索栏等单个控件仍用 `veiledFill` 预合成（控件形状即栏体）。

### 连续圆角（Squircle）

全库圆角容器（卡片 / 胶囊 / 面板 / 转场前缘）均为 **Squircle 连续圆角**：
曲率自直线平滑过渡（G2 连续），边缘高光不打折 —— 普通 RRect 的曲率在
接点从 0 跳到 1/r，高光会打出一个「折」。实现为每角一段三次贝塞尔
（瓦片 = 半径 × 1.1、控制点比例 0.643；思路参考 flutter_miuix
`foundation/miuix_squircle.dart`，Apache-2.0，按本库度量驱动风格重写）。

- **半径语义不变**：各 metrics 里的圆角值仍是名义半径，只换「怎么画」，
  外接几何逐像素不变；胶囊（半径吃满短边）端头为**真半圆** —— squircle
  只修饰有过渡段的部分圆角，不修饰完整端头（45° 径向鼓 4.8% 会失真）；
- **API 面**：`MiSquircleBorder`（ShapeDecoration 用）、`MiSquircleClipper`
  （ClipPath 用）、`MiSquircleShadowPainter`（BoxShadow 的 squircle 版 ——
  ShapeDecoration 不带 boxShadow，带投影的表面用它垫底）；
- **不适用处**：真圆（取消钮 / 返回钮 / FAB）、悬停 / 焦点包装层的
  `borderRadius` 参数（5.6% 叠色下角差不可辨，保留参数避免 API 破坏）。

## 动效体系

动效规格（弹簧 / 时长 / 曲线）与透明参数同构：跨组件复用的动效只定义于
`MiMotionTokens`（`theme/motion_tokens.dart`），组件私有动效留在各
`*_metrics.dart`，实现层不许裸写数值字面量 —— 由
`test/motion_config_test.dart` 源码扫描约束。

- **语义命名**：名字说的是「什么时候用」，不是「数值是多少」。已收录：
  按压叠色 150ms `easeOutQuad`（弹框按压度量）、按压反馈 420/300ms
  `easeOut`（顶栏返回钮度量，搜索取消钮推导沿用 —— 同一套按压语言，
  三方同值由测试钉住）、弹出面板展开 / 收回弹簧（拨号键盘录屏拟合：
  ζ≈0.807 过冲 ~1.4% / 临界阻尼无过冲）；
- **换算工具** `miSpring(damping, response)`：按 Folme 口径
  `stiffness = (2π/response)²` 把设计侧的「阻尼比 + 响应时间」换算为
  Flutter 弹簧（思路参考 flutter_miuix，Apache-2.0，按本库风格重写）；
  已有度量值不强迁 —— 它们是素材拟合的真源，两边注释互写换算关系；
- **三层归属**：跨组件 → tokens（真身）；组件私有 → metrics（玻璃栏
  飞行 / 果冻形变、顶栏搜索转场等）；已迁走的旧常量（如
  `MiTopBarMetrics.pressFadeInMs`）以**同源转发**保留，调用点零改动，
  新代码直接取 token。

## 滚动接线

`MiTopBar` 的折叠位移不再要求逐页手写接线：把滚动体与顶栏包进
`MiScrollBinder`，顶栏不传 `scrollOffset` 即随滚动折叠 —— 位移经
`ValueNotifier`（等值去重）+ 作用域广播，消费者只重建自己一层，与手写
`ValueListenableBuilder` 等价：

```dart
MiScrollBinder(
  child: Stack(children: [
    Positioned.fill(child: ListView(...)),   // 滚动内容
    Positioned(top: 0, child: MiTopBar(...)), // scrollOffset 不用传
  ]),
)
```

- **只认 depth == 0 且同方向的滚动**：嵌套滚动体（depth ≥ 1）与反方向
  滚动体（横向胶囊行）不驱动竖向折叠；方向可用 `axis` 换；
- **显式 `scrollOffset` 压过作用域**：从同一滚动量派生两个消费者
  （如滚动降 σ 的 `sigmaScale`）时仍手写接线；
- **不接管滚动体**：`Scrollbar` / `ScrollController` 仍由页面自持；
  无滚动时位移恒 0，与旧默认行为逐像素一致。

## 搜索态

搜索两条路径都支持，按页面结构选用：

**① 原地搜索态**（`MiTopBar.searchActive`）—— 搜索栏就地变输入框，右侧淡入
取消钮（`MiSearchCancelButton`），胶囊标签行淡出并退出排版（`occupiedHeight`
由 156dp 收至 100.1dp）；进入 180ms（起手静止 9ms + 位移 `easeOutQuint`），
线性淡出类收进前 70% 时间，退出 150ms 走独立曲线（不反向播进入曲线）。取消钮
淡入与位移不同步、作用在「搜索态可见度」的中段。示例在「分类」页。

> **转场期的两条绘制约束**：① 胶囊行与取消钮的淡出**乘 alpha**（组件自带的
> `fade` 参数），不套 `Opacity` —— saveLayer 会让子树里 backdrop 变空（磨砂
> 整段消失）、并每帧多一次离屏合成；② 材质盒高在转场中**钉住不插值**，否则
> 磨砂段的 `ClipRect` 每帧重定位、整条头部区的全宽高斯每帧重跑。

**② 推入搜索页**（`MiCardPageRoute`）—— 整页自右缘滑入（见上一节），落定后
头部为「返回圆钮 + 输入框 + 搜索钮」三段：头部行顶缘 52.2dp、圆钮 ⌀44.1dp、
圆钮与输入框 / 输入框与搜索钮各间距 11dp、搜索钮 53.5×40.9dp。示例在首页。

<img src="doc/preview/search_state_light.png" width="180" alt="浅色原地搜索态" /> <img src="doc/preview/search_state_dark.png" width="180" alt="深色原地搜索态" /> <img src="doc/preview/search_page_dark.png" width="180" alt="推入搜索页" />

> 宿主建议：搜索态下收起 App 级导航（专注输入），且键盘弹出时保持画面尺寸
> （`Scaffold(resizeToAvoidBottomInset: false)`），由键盘覆盖而非压缩布局。

> 切换底栏显隐请用换结构（`Visibility` / 条件子树）而非 `Opacity` 淡出，
> 理由同上文「形态切换」。

## 响应式

框架层 `src/layout/responsive.dart` 提供断点判定与等比缩放画布，
示例层 `DemoStage` 据此把内容摆进任意窗口。三类断点各司其职：

| 档位 | 窗口逻辑宽 | 内容列宽 | 网格列数（主题卡 / 展示位） | 导航形态 |
|---|---|---|---|---|
| compact | < 600dp | ≤ 画布宽（393 设计宽） | 3 竖版 / 4 | 底部栏 |
| medium | 600…1023dp | 铺满（页边距 32） | 3 竖版 / 6 | 侧栏（窄栏 95.4） |
| expanded | ≥ 1024dp | **≤ 1120 居中** | 6 横版 / 8 | 侧栏（**展开栏 176**） |

- **窗口断点**（`MiViewport` / `MiBreakpoints.ofWidth`）：决定外壳是否加宽内容；
- **容器断点**（`MiBreakpoints.usesSideNav`，严格 > 600）：决定导航形态；
  判据跟随容器宽度而非窗口宽度，手机画布嵌入宽窗口也不会切换形态；
  同一断点链上再分一层：容器宽 ≥ 1024 换**展开侧栏**（`usesExpandedRail`），
  平板竖屏仍走窄栏 —— 展开栏 + 留白会吃掉 768 宽的 26%；
- **内容断点**（`MiResponsiveGrid`，按容器宽切列）：决定网格列数；
  给了 `maxCellWidth` 时列数还会随宽度**连续增长**，只加列、不把卡片拉宽。

三者判据不同源，请按上表分别取用。等比缩放画布 `MiScaledCanvas` 只缩不放
（`scale = min(1, 可用宽/设计宽, 可用高/设计高)`）：不溢出、不变形，1:1 时
不引入任何变换层。

### 宽屏配方（`MiContentColumn`）

所有度量都在 393dp 手机宽上取得，宽屏若直接沿用，卡片与列表行会被等比拉伸
（1366dp 时单张卡 500dp 宽、设置行 1200dp 长，开关孤零零贴在屏边）。宽屏
需要的是**几条形态规则**，而不是更大的像素：

| 规则 | 取值 | 依据 |
|---|---|---|
| 内容列上限 | 1120dp（`MiBreakpoints.contentMaxWidth`） | 推导：桌面阅读列常见 1000…1200；1120 放得下 5 张 200dp 卡，与手机 3 列同密度 |
| 宽屏页边距 | 32dp（`MiDimens.spaceXxxl`） | 推导：24 在 1000dp 以上偏窄、40 吃掉列宽 |
| 卡片比例 | 手机竖版 259:472（度量）→ 桌面 16:10 横版 | 推导：1366×768 竖版卡一屏只 1.4 行，横版 2 行以上 |
| 单元宽上限 | 主题卡 240dp（`MiResponsiveGrid.maxCellWidth`） | 推导：平板竖屏 736 宽 → 3 列，桌面 → 6 列 |
| 表单内容列 | 720dp（示例「我的」页） | 推导：再宽「标签在左、开关在右」要来回扫视 |
| 展开侧栏 | 176dp（`MiGlassSideNavMetrics.expandedRailWidth`） | 推导：按标签实际字号 10.5dp 反推（8 字 169 + 余量）；宽度跟着内容走 |
| 顶栏顶部让位 | 24dp（`MiTopBarMetrics.desktopHeaderTopInset`） | 推导：窗口没有状态栏，留度量 56 会悬出空带 |
| 搜索栏限宽 | 520dp（`MiTopBar.searchBarMaxWidth`） | 推导：1120 列上满宽搜索框难用且不像桌面应用，右侧留给动作区 |
| 桌面弹窗 | 限宽 440dp / 圆角 16（`MiDialogMetrics` 宽屏档） | 推导：正文行长 ~40 字可读上限；居中卡通行圆角（手机 49.3 是贴底卡度量） |
| 桌面推入转场 | 4dp 抬起 + 同色幕布淡入 220ms（`MiCardPageRouteMetrics` 宽屏档） | 推导：大圆角滑入 + 视差在桌面读作「两个窗口叠在一起」 |

`MiContentColumn` 只限制**内容**：页面底色仍铺满窗口，纵向撑满，不加任何
视觉包装（不做圆角卡片、不加投影）。手机 / 平板画面本来 ≤ 1120dp，套上
也等于未启用，所以这一层可以恒定保留、不按断点增删（增删会重建页面、
跨断点时滚动位置归零）。

### 指针悬停（`MiHoverFeedback`）

参考素材来自触屏手机，悬停语义是**推导**的：叠色 = 按压高光的 60%
（白/黑 @5.6%，`MiTransparencyTokens.hoverOverlayFor`）+ 手型光标，150ms
淡入淡出。已覆盖主题卡、胶囊标签、按钮、搜索栏（可点形态）、底部 / 侧边
导航条目，以及弹框按钮与列表行、顶栏返回钮、搜索取消钮（后四者为推导
补齐）；禁用态不给悬停暗示。新组件的悬停请走统一入口 `MiPressable`
（内部即复用本件，见「键盘可达性」）。

实现上刻意用**实色 `AnimatedContainer`**：`Opacity` / `FadeTransition` 会
引入 `saveLayer`，本库磨砂子树里一旦出现 saveLayer，下层 `BackdropFilter`
的 backdrop 变空（磨砂消失）。未悬停时叠色全透明、结构恒定 → 黄金图与
触屏行为零差异。宽屏另有可见滚动条（`Scrollbar(thumbVisibility: true)`，
手机档不显示）。

<img src="doc/preview/adaptive_phone.png" width="120" alt="手机 393×856" /> <img src="doc/preview/adaptive_small_window.png" width="120" alt="小窗 260×470" /> <img src="doc/preview/adaptive_tablet.png" width="200" alt="平板 768×1280" /> <img src="doc/preview/adaptive_desktop.png" width="420" alt="桌面 1366×768" />

桌面浅色（侧栏玻璃体与投影落在浅底上，无拼接缝）：

<img src="doc/preview/adaptive_desktop_light.png" width="520" alt="桌面 1366×768 浅色" />

### 键盘可达性

参考素材来自触屏手机，键盘语义是**推导**的（与悬停同一前提）：

- **`MiFocusRing`** —— Tab 聚焦可点元素时，在其**边界外侧**画 2dp 强调描边
  （亮 = 强调蓝 / 暗 = 白，推导值），Enter / Space 触发 `onActivate`。
  描边是**实色 `AnimatedContainer`**：未聚焦时全透明、结构恒定 → 黄金图零变化；
  `enabled: false` 时连 `Focus` 都不挂（不参与 Tab 遍历）。经统一入口
  `MiPressable` 接入 `MiButton`。
- **`MiPressable`**（统一入口）—— 可点元素的三态反馈包装件：按压状态机
  （收编弹框按钮 / 弹框列表行 / 返回钮 / 取消钮的四处重复实现）+ 悬停叠色
  + 焦点环，一次包装齐备；禁用（`onPressed == null`）三态全关、手势层吸收
  命中不响应。按压**视觉**经 `pressBuilder` 留在组件层 —— 时序与颜色是各
  组件度量（弹框 150ms 换压色、返回钮 / 取消钮 420/300ms 圆盘淡入出），
  包装件只提供 `pressed` 状态。已接入 `MiButton`、主题卡、胶囊行与上述
  四处站点（后四处的悬停 / 焦点为推导补齐，静止态零像素）；
  `MiSearchBar` **刻意不做** Tab 停靠 —— 点按进搜索态时点击会把焦点给到
  包装层（`Focus.hasFocus` 含后代聚合），与可编辑态的 autoFocus 互相干扰
  （预览实测暗色描边常驻），搜索的键盘可达性走 ⌘K / 宿主路径。
- **`MiSearchShortcuts`**（示例层）—— ⌘ / Ctrl + K 聚焦搜索、Esc 退出当前
  浮层 / 搜索态（`onEscape: null` 时不注册 Esc、继续冒泡给系统）。
  快捷键沿焦点链冒泡，所以搜索框获得焦点后 ⌘K 仍被这一层接住。

> **包装层必须结构恒定**：`_keyboardScope` 三档都挂 `MiSearchShortcuts`，
> 只切其 `autofocus`（手机档不抢焦点 —— 触屏没有物理键盘，抢一次焦点还会把
> 搜索光标的闪烁相位推偏）。跨断点**增删**这层会让页面 Element 重建、滚动
> 位置归零，与「内容列不能按断点增删」是同一条坑。

## 性能

磨砂（`BackdropFilter`）是本库最主要的绘制开销：每帧对 backdrop 重算全
QUAD 高斯，滚动时随 backdrop 变化。为此将「单次构建的模糊层数 + 覆盖面积
（dp²）」固化为性能预算（`test/perf_budget_test.dart`），防止渲染开销回退：

| 形态（深色） | 层数 / 覆盖面积 |
|---|---|
| 手机 393×856 | 首页 / 分类 2 层 / 75,701 dp² · 我的 6 层 / 35,799 dp² |
| 平板 768×1280 | 首页 / 分类 2 层 / 117,843 dp² · 我的 6 层 / 52,142 dp² |
| 桌面 1366×768 | 首页 / 分类 2 层 / **170,050** dp² · 我的 6 层 / **92,174** dp² |

> 桌面档分层（实测）：顶栏磨砂 1120 × **124** = 138,880（列宽触 1120 上限；
> 高 124 = 桌面 `headerTopInset` 24 + 搜索栏 44.1 + 间隙 16 + 胶囊行 39.9，
> 不是手机的 156）+ 展开侧栏 176 × 177.1 = 31,170。比窄栏时代（191,615）
> **降 ~21k** —— 收窄栏宽与桌面顶栏让位 24 两处一起省的；**层数没变**（一次
> 大 filter 比多次小 filter 便宜），阈值按实测 +3% 重标为 175,000。

**滚动降 σ**：磨砂 σ 缩放随滚动**速度**逐帧连续映射（demo `_ScrollSigma`：
0.6…1.0，含惯性收尾的平滑回升）—— 实时渐变，不在停顿瞬间跳变；σ 与高斯
成本近似线性，运动掩蔽下视觉几乎无差，GPU 省近半。入口是
`MiGradientBlur.sigmaScale` / `MiTopBar.sigmaScale`（默认 1.0）。

桌面那一档被**内容列 1120dp 上限**封顶：栏宽收到 176 后可用宽是
1366 − 201.5 = 1164.5，已超过 1120 → 顶栏磨砂宽度钉在 1120，更宽的窗口也
不再涨（首页 / 分类是「头部区渐进曲线铺满一条栏」，我的页是大标题形态的
5 段渐进曲线 + 展开栏）。

已内置的等效优化（视觉零差异）：

1. **跳过被完全遮挡的模糊段**：深色顶栏不透明压色覆盖的区段不参与模糊
   （`MiTopBar.visibleBlurBands`）；
2. **胶囊行模糊合并**：全部胶囊形状一次 `ClipPath` 裁切 + 单次 backdrop
   模糊，相邻胶囊不串色；
3. **`ImageFilter` 按 σ 缓存复用**（`src/foundations/filter_cache.dart`），
   σ < 0.5dp 的段（亚像素高斯）不绘制。

性能验证请在 profile 模式下进行（debug 渲染开销数倍于 profile）：

```bash
flutter run --profile                       # 运行后按 P 打开性能 overlay
adb shell dumpsys gfxinfo com.example.bottom_nav_demo reset
# … 在应用里连续滚动 / 切换约 20 秒 …
adb shell dumpsys gfxinfo com.example.bottom_nav_demo | Select-String "Janky frames"
```

## 架构

```
lib/
├── mi_like_ui.dart          # 唯一对外 API（barrel：分区导出 + 分层说明）
├── main.dart                # 演示应用入口
├── demo/                    # 示例层（演示 app；不参与库导出）
│   ├── demo_app.dart        #   外壳：明暗切换 / 设备语境 / 导航形态
│   ├── mock_pages.dart      #   页面入口 MockPage + 共享小件 + part 声明
│   └── pages/               #   按页面拆的 part：profile · home · showcase · search
└── src/
    ├── theme/               # 设计 token（颜色 / 文字 / 间距 / 透明·磨砂 / 动效 / 行几何 / 各组件配色）
    ├── foundations/         # 视觉与交互基元（squircle · 按压 / 悬停 / 焦点 · 滤镜缓存 · 格位数学）
    ├── layout/              # 响应式与滚动（断点 / 视口 / 缩放画布 / 内容列 / 自适应网格 / 滚动作用域）
    ├── components/          # 组件层（类别 / 组件名 /）
    │   ├── navigation/      #   top_bar · glass_nav_bar · glass_side_nav_bar · pill_tab_bar · card_page_route
    │   ├── buttons/         #   button · action_entry
    │   ├── inputs/          #   search_bar（含取消钮）· switch · checkbox · slider
    │   ├── lists/           #   settings_row（卡片 / 行 / 图标块）· preference_tile
    │   ├── cards/           #   theme_card
    │   └── effects/         #   gradient_blur
    ├── overlays/            # 浮层：popup_host（宿主 + 注册表）+ dialog · menu · bottom_sheet · pull_up_panel · snackbar · floating_toolbar
    └── icons/               # 图标 painter 合集

test/                        # 单元 / 交互 / 视觉回归 / 约束守门
docs/                        # 架构 · 模块接口 · 使用与配置
```

| 层 | 职责 |
|---|---|
| 导出层 `lib/mi_like_ui.dart` | 唯一对外 API 面；`architecture_test` 检查死链与覆盖 |
| 主题层 `src/theme/` | 设计 token 单一来源：透明 / 磨砂在 `transparency_tokens.dart`，跨组件动效在 `motion_tokens.dart`，列表行几何在 `row_tokens.dart`，各组件配色在 `<组件>_tokens.dart` |
| 基元层 `src/foundations/` | 与业务无关的视觉 / 交互零件（连续圆角、三态反馈、滤镜缓存、格位数学） |
| 布局层 `src/layout/` | 响应式三断点与滚动位移作用域 |
| 组件层 `src/components/` | 可复用组件：widget + metrics（+ 内部 painter） |
| 浮层 `src/overlays/` | 宿主与注册表 + 全部覆盖层（弹框 / 菜单 / 抽屉 / 面板 / 轻提示 / 悬浮容器） |
| 图标 `src/icons/` | 导航图标 painter 合集（`*IconPainter`） |
| 示例层 `lib/demo/` | 演示应用，模拟真实使用方 |

依赖只允许自上而下（`theme` ← `foundations` ← `layout` ← `components` ←
`overlays`），由 `test/architecture_test.dart` 逐条断言；规则与理由见
[docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)。

## 开发与贡献

```bash
flutter run      # 运行演示应用
flutter test     # 全量测试（含视觉回归）
```

**命名与组织约定**

- 公共类型 `Mi` 前缀（`MiGlassNavBar`、`MiColors`）；图标 painter 用
  `*IconPainter`
- 文件名 snake_case，且与主类同名去前缀（`glass_side_nav_bar.dart` 里放
  `MiGlassSideNavBar`）；几何进 `<文件名>_metrics.dart`，配色进 `theme/`
  对应 `<组件>_tokens.dart`，内部 painter 进 `<文件名>_painter.dart`
- 依赖只允许自上而下：`theme` ← `foundations` ← `layout` ← `components` ←
  `overlays`（`test/architecture_test.dart` 断言）
- 使用方与测试只 import barrel；未导出的 `src/` 实现不承诺 API 稳定
  （`architecture_test` 检查每个 export 都有对应文件、每个实现文件都被导出）
- 透明 / 磨砂、跨组件动效、列表行几何各有**唯一来源**，其余令牌与组件只引用

**新增组件流程**

1. `src/components/<类别>/<组件名>/`（浮层则 `src/overlays/<组件名>/`）建目录：
   `<组件名>.dart` + `<组件名>_metrics.dart`（+ 可选 `<组件名>_painter.dart`）
2. 样式取主题层令牌，缺失则先补令牌（先判断属于全局 / 组件配色 / 组件几何）
3. barrel 补一行 `export`（漏了会被 `architecture_test` 抓到）
4. 补测试 `test/<组件名>_test.dart`，并在 `demo/pages/showcase_page.dart` 加一节陈列
5. `flutter analyze` + `flutter test` 全绿后提交

完整版（含口径注释与守门测试清单）见
[docs/ARCHITECTURE.md §7](docs/ARCHITECTURE.md)。

**测试**

- 单元 / 交互测试：`test/*_test.dart`
- 视觉回归：`test/*_golden_test.dart`、`test/preview_capture_test.dart`
  （文档配图亦由此生成，样式变更后以
  `flutter test --update-goldens test/preview_capture_test.dart` 刷新）
- 性能预算：`test/perf_budget_test.dart`
- 令牌约束：`test/transparency_config_test.dart`（透明）、
  `test/motion_config_test.dart`（动效）
- 分层与 barrel：`test/architecture_test.dart`

## 设计规格与度量

本库的视觉 / 动效参数以**设计度量**为准：从设计参考素材按像素测量、换算为
统一设计宽度（393dp）下的规格值；无直接参考的派生值标注**推导**并在源码注释
中写明换算来源。度量数据与推导过程记录于各组件 `*_metrics.dart` 与
`theme/*_tokens.dart` 的文档注释，排版落点采用基线锚定保证跨字体稳定，
渲染行为由视觉回归测试锁定。

## 路线图

- [x] `MiGlassNavBar` — 玻璃悬浮底部导航栏
- [x] `MiGlassSideNavBar` — 玻璃悬浮侧边导航栏
- [x] `MiPillTabBar` — 胶囊分类标签行
- [x] `MiButton` — 胶囊按钮（三形态 × 两档尺寸，可带前置图标 / 最小宽）
- [x] `MiFloatingActionButton` — 浮动操作按钮（导航栏槽位圆钮复用同一件）
- [x] `MiSearchBar` / `MiSearchCancelButton` — 搜索栏与取消钮
- [x] `MiTopBar` — 大标题折叠顶部导航栏（材质 / 头部区 / 搜索态）
- [x] `MiGradientBlur` — 顶部渐进模糊
- [x] `MiThemeCard` — 主题卡片
- [x] `MiDialog` — 弹框（含纵向操作列表形态）
- [x] `MiMenu` — 锚定菜单（单选 / 级联 / 多分组禁用、锚点翻转与夹紧）
- [x] `MiPullUpPanel` — 弹出面板（按钮弹起 / 弹簧动效）
- [x] `MiBottomSheet` — 底部弹窗（弹簧滑入 / 手柄下拉 / 只圆上两角）
- [x] `MiFloatingToolbar` — 悬浮工具栏（胶囊托盘 + 按形状投影）
- [x] `MiCheckbox` — 复选框（三态 / 勾号 trim 动效）
- [x] `MiSwitch` / `MiSlider` — 开关（点按 / 拖拽 / 放大）与滑条（点按跳转 / 关键点 / 磁吸 / 反向）
- [x] `MiPreferenceTile` — 与列表行同族的通用设置行
- [x] `MiCardPageRoute` — 页面推入转场
- [x] `MiSettingsCard` / `MiSettingsRow` / `MiSettingsTile` — 设置分组卡片与行
- [x] 响应式工具 — `MiScaledCanvas` / `MiResponsiveGrid` / `MiViewport` / `MiBreakpoints`
- [x] `MiTheme` — App 级主题注入点（模式一处声明 + 品牌色 / 页底色注入）
- [ ] `MiForm` — 表单

## 版本记录

见 [CHANGELOG.md](CHANGELOG.md)，版本号遵循 [Semantic Versioning](https://semver.org/)。
