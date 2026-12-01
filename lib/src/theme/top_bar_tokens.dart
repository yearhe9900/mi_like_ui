import 'package:flutter/painting.dart';

import 'colors.dart';
import 'gradient_blur_tokens.dart';
import 'theme_mode.dart';
import 'transparency_tokens.dart';

/// 顶部导航栏 [MiTopBar] 的**材质**（磨砂 + 叠色）与配色 token。
///
/// 材质由两层组成，两层都逐帧度量：
///  1. **磨砂**：backdrop 高斯模糊，σ 沿 y 递减（栏顶 5.37dp → 119dp 归零），
///     以分段定 σ 的阶梯实现（见 [MiTopBarPalette.blurBands]）；
///  2. **叠色**：[MiTopBarPalette.scrimGradient] —— 顶部最深、向下渐隐。
///
/// ## 磨砂（本轮新增，度量）
///
/// Source: 1220×2656 亮色「我的」页素材（24.26 fps，采样密度
/// s = 393/1220 = 0.32213 dp/px）。**顶栏内不内嵌任何组件**，
/// 因此可以纯粹观察材质本身：
///
///  * 头像（圆形照片，直径 87dp）随滚动进入栏内后边缘被抹开，而它在栏外
///    时边缘只有 1.4px 宽 —— 这是 backdrop 模糊的直接证据；
///  * 模糊强度沿 y **向下衰减**：以头像竖直边缘（水平剖面，**不受纵向
///    滚动运动模糊影响**）的 10-90% 宽度换算
///    （高斯阶跃 w₁₀₋₉₀ ≈ 2.563σ），并用「同行锐利内容 + 频谱比
///    log(S₁/S₀) = −2π²σ²f²」两种独立方法交叉验证：
///
///    | y (dp) | 有效 σ (dp) | 说明 |
///    |--------|-------------|------|
///    | 0…35   | 5.30…5.37   | 平台段 → 即实现用的 σ |
///    | 50.1   | 4.96        | 开始衰减 |
///    | 67.5   | 4.34        | |
///    | 90.0   | 1.85        | |
///    | 102.9  | 0.76        | |
///    | 108.7  | 0.27        | |
///    | ≥119   | 0           | 完全锐利 |
///
/// 模糊是**连续渐隐**而非硬边：平台段的 10-90 宽度（42.7px）比中段
/// （67.5dp 处 34.5px）宽 —— 这正是「模糊结果按 m 与原内容混合」的
/// 特征（m<1 时台阶跳变落在 10-90 带内，宽度收敛到 2.08σ）。
///
/// ⚠️ 实现上**做不到**原生的"连续衰减"：Flutter 的 backdrop 模糊只支持
/// 定 σ，而用半透明遮罩（`ShaderMask` / `Opacity`）去按位置削弱它会让
/// backdrop 失效（详见 [MiTopBarPalette.blurBands]）。故用 8 段定 σ 阶梯
/// 近似，段高 ≤ 17dp、相邻 σ 比 ≤ 1.5。
///
/// ## 叠色
///
/// **亮 / 深两色同配方**（Telegram iOS 26 风格「渐进雾化」指南，外部真机
/// 验证作交叉参考；去实底改版）：α 峰值亮 0.860 / 深 0.880，52% 处
/// 0.680 / 0.700，80% 处 0.240 / 0.260，盒底归零 —— **全段半透明、
/// 绝不拉到实底**（1.0）。指南的核心主张：遮住锐利文字主要靠下层磨砂
/// 柔焦，色罩只需 0.86…0.88 峰值保证对比度；实底会把滚动内容糊成厚重的
///「死黑墙 / 死白墙」。
///
/// 基色不变：亮 = 页底色 #F3F3F3（反解排除白色叠加）、深 = 纯黑。
/// 历史度量（旧口径，本轮被指南配方取代）：亮色 α 0.650 → 0（122.4dp，
/// 1-D 逐行反卷积 + PAVA）；深色顶部不透明黑 1.000 直到 63.6dp（HyperOS
///「显示与亮度」页透射比反解）—— 深浅两页各自度量的先例保留在 git 历史。
///
/// 磨砂阶梯的一段：`[top, top + height)` 区间内用定 σ 的 backdrop 模糊。
///
/// 定义已搬到 [MiTopBarBlurBand] 的**权威位置** `gradient_blur_tokens.dart`
/// （这层渐进模糊属于内容区、不属于顶栏）；此处 export 保持旧引用可用。
export 'gradient_blur_tokens.dart'
    show MiTopBarBlurBand, MiGradientBlurProfile, MiHeaderBlurProfile;

/// 墨色沿用框架前景色 [MiColors.foreground]（度量标题笔画内部 246）；
/// 返回圆钮按压反馈为**白 @9.4%**（叠纯黑底度量 24 级，圆盘内均匀），
/// 浅色配方取同 alpha 的反相黑 @9.4%。
class MiTopBarPalette {  const MiTopBarPalette({
    required this.scrimGradient,
    required this.ink,
    required this.pressHighlight,
    this.scrimOpaqueBottom = 0,
  });

  /// 顶栏叠色：纵向渐变，顶部最深 → 盒底完全透明（渐变坐标按**绘制盒**
  /// 归一化 = 遮罩盒高 [MiTopBarMetrics.scrimHeight] 128.9dp + 底缘羽化
  /// [MiGradientBlurProfile.edgeFeather] 14dp，停点是比例值、随盒拉伸）。
  final Gradient scrimGradient;

  /// 标题墨色 / 返回箭头墨色。
  final Color ink;

  /// 返回圆钮按压反馈圆盘底色（半径 = 圆钮半径，度量平坦无角向变化）。
  final Color pressHighlight;

  /// 叠色**完全不透明**段的下沿（dp，距栏顶）。其上区域的模糊结果被 100%
  /// 遮住 —— 渲染时可以直接跳过那几段 backdrop 模糊（零视觉差异的省帧优化，
  /// 见 [MiTopBarBlurBand] 与 `MiTopBar.build`）。
  ///
  /// * 当前内置配方（亮 / 深 / 透明）**全部为 0**：去实底改版后叠色峰值
  ///   0.860 / 0.880、全段半透明，一段模糊都不能省；
  /// * 保留该机制供宿主自叠**不透明**压色时使用（传下沿 dp 即可省帧）。
  final double scrimOpaqueBottom;

  // ── 磨砂材质（明暗通用） ────────────────────────────────────────────────
  // 权威定义在共享的透明配置 `transparency_tokens.dart` + 曲线结构
  // `gradient_blur_tokens.dart`（这层渐进模糊属于内容区，见 `MiGradientBlur`）；
  // 这里转发保持旧引用可用，取值与文档见那两个文件。

  /// 栏顶**平台段**的 blur σ（dp）= [MiGradientBlurProfile.sigma]（5.37）。
  static const double blurSigma = MiGradientBlurProfile.sigma;

  /// 度量 σ(y) 的**分段强度表** = [MiGradientBlurProfile.bands]。
  static final List<MiTopBarBlurBand> blurBands =
      MiGradientBlurProfile.bands;

  /// 深色配方（Telegram iOS 26 风格指南配方；去实底：峰值 0.880、全段半透明）。
  ///
  /// 色值（含各档 α）在 [MiTransparencyTokens.scrimGradientDark]，这里只给
  /// 几何：指南停点 0% / 52% / 80% / 100%（比例值，随绘制盒拉伸）。
  static const MiTopBarPalette dark = MiTopBarPalette(
    scrimGradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      stops: [
        0.0, // 0%   —— alpha 0.880
        0.52, // 52%  —— 0.700
        0.80, // 80%  —— 0.260
        1.0, // 100% —— 0.000（盒底归零，含 14dp 羽化带）
      ],
      colors: MiTransparencyTokens.scrimGradientDark,
    ),
    ink: MiColors.foreground,
    pressHighlight: MiTransparencyTokens.pressHighlightDark,
    // 去实底：峰值 0.880 < 1 → 无实心段，模糊一段都不能省
    scrimOpaqueBottom: 0,
  );

  /// 浅色配方（同指南配方：页底色 #F3F3F3，峰值 0.860 → 盒底 0）。
  static const MiTopBarPalette light = MiTopBarPalette(
    scrimGradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      stops: [
        0.0, // 0%   —— alpha 0.860
        0.52, // 52%  —— 0.680
        0.80, // 80%  —— 0.240
        1.0, // 100% —— 0.000（盒底归零，含 14dp 羽化带）
      ],
      colors: MiTransparencyTokens.scrimGradientLight,
    ),
    ink: MiColors.foregroundLight,
    pressHighlight: MiTransparencyTokens.pressHighlightLight,
    // 亮色全段半透明（峰值 0.860），模糊一段都不能省
    scrimOpaqueBottom: 0,
  );

  /// 按明暗模式取配方。
  static MiTopBarPalette of(MiThemeMode mode) =>
      mode == MiThemeMode.dark ? dark : light;

  /// **透明顶栏配方档**（推导档，非度量：素材没有透明顶栏样张；面向阅读页
  /// 这类「顶栏叠在任意内容上、靠零件亮边读分隔」的形态，如下游 MReader
  /// 阅读页）。
  ///
  /// 一档命名配方 = 零叠色（[scrimGradient] 全透明、[scrimOpaqueBottom] = 0）；
  /// 完整形态再关磨砂、亮边常驻，一行切换（墨色/按压高光随明暗取
  /// [transparentFor]）：
  ///
  /// ```dart
  /// MiTopBar(
  ///   title: '章节名',
  ///   showBlur: false,               // σ=0：栏内无磨砂
  ///   showSurface: false,            // 零叠色（本档双保险）
  ///   palette: MiTopBarPalette.transparentFor(themeMode),
  ///   rimProgress: 1.0,              // 内缘亮边常驻（默认即 1.0）
  /// )
  /// ```
  ///
  /// 栏内不压任何材质，标题 / 零件与内容的分隔只靠内缘亮边（
  /// `MiGlassRimPainter`）与墨色对比。
  static const MiTopBarPalette transparent = MiTopBarPalette(
    scrimGradient: _clearScrim,
    ink: MiColors.foreground,
    pressHighlight: MiTransparencyTokens.pressHighlightDark,
    scrimOpaqueBottom: 0,
  );

  /// 透明档（随明暗取墨色 / 按压高光；叠色两档同为零叠色）。
  static MiTopBarPalette transparentFor(MiThemeMode mode) =>
      mode == MiThemeMode.dark
          ? transparent
          : const MiTopBarPalette(
              scrimGradient: _clearScrim,
              ink: MiColors.foregroundLight,
              pressHighlight: MiTransparencyTokens.pressHighlightLight,
              scrimOpaqueBottom: 0,
            );

  /// 零叠色渐变（透明档专用：两端全透明，开 [showSurface] 也不压任何色）。
  static const LinearGradient _clearScrim = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [MiTransparencyTokens.clear, MiTransparencyTokens.clear],
  );
}
