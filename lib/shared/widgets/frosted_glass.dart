import 'dart:ui';

import 'package:flutter/material.dart';

/// 磨砂玻璃容器：对控件后方的真实背景做高斯模糊。
///
/// 与普通的半透明底色不同，这里用 [BackdropFilter] 模糊按钮背后已经绘制
/// 的内容（背景图 / 渐变），再用一层淡色雾面 + 极细描边叠在上面。
/// [ClipRRect] 负责把模糊裁进圆角，避免模糊溢出到控件之外。
class FrostedGlass extends StatelessWidget {
  const FrostedGlass({
    super.key,
    required this.child,
    this.blur = 16,
    this.tint,
    this.opacity,
    this.radius = 24,
    this.padding = EdgeInsets.zero,
    this.border,
    this.borderWidth = 0.8,
    this.clipBehavior = Clip.antiAlias,
  });

  /// 磨砂面板里的内容（图标、头像、文字等，保持清晰不参与模糊）。
  final Widget child;

  /// 背景模糊强度（sigma）。数值越大越雾。
  final double blur;

  /// 雾面底色，默认为白色（浅色主题）/ 白色低透明度（深色主题）。
  final Color? tint;

  /// 雾面底色不透明度；为空时按主题亮度取默认值。
  final double? opacity;

  /// 圆角半径；传足够大的值即为圆形 / 胶囊形。
  final double radius;

  final EdgeInsetsGeometry padding;

  /// 自定义描边；为空时使用主题自适应的细微浅色描边。
  final Border? border;

  final double borderWidth;

  final Clip clipBehavior;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final Color resolvedTint = tint ?? Colors.white;
    final double resolvedOpacity = opacity ?? (isDark ? 0.10 : 0.52);
    final BorderRadius borderRadius = BorderRadius.circular(radius);
    final Border resolvedBorder =
        border ??
        Border.all(
          color: Colors.white.withValues(alpha: isDark ? 0.16 : 0.42),
          width: borderWidth,
        );

    return ClipRRect(
      borderRadius: borderRadius,
      clipBehavior: clipBehavior,
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: blur,
          sigmaY: blur,
          tileMode: TileMode.clamp,
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: resolvedTint.withValues(alpha: resolvedOpacity),
            borderRadius: borderRadius,
            border: resolvedBorder,
          ),
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}
