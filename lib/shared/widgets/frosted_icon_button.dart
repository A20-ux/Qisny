import 'package:flutter/material.dart';

import 'frosted_glass.dart';
import 'ios_tactile.dart';

/// 顶栏用的磨砂圆形图标按钮。
///
/// 视觉上是「磨砂玻璃圆盘 + 清晰图标」，几何尺寸与原来的 [IosIconButton]
/// 完全一致（同样的直径、内边距与最小点击区域），所以不会影响顶栏布局。
class FrostedIconButton extends StatelessWidget {
  const FrostedIconButton({
    super.key,
    this.icon,
    this.builder,
    this.onTap,
    this.onLongPress,
    this.size = 20,
    this.padding = const EdgeInsets.all(6),
    this.diameter = 44,
    this.blur = 14,
    this.opacity,
    this.semanticLabel,
    this.tooltip,
    this.enabled = true,
    this.color,
    this.pressedColor,
  }) : assert(
         icon != null || builder != null,
         'Either icon or builder must be provided',
       );

  final IconData? icon;
  final Widget Function(Color color)? builder;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final double size;
  final EdgeInsets padding;

  /// 圆盘直径，同时也是最小点击区域。
  final double diameter;

  /// 背景模糊强度，可按按钮单独微调。
  final double blur;

  /// 雾面不透明度，为空时跟随主题。
  final double? opacity;
  final String? semanticLabel;
  final String? tooltip;
  final bool enabled;
  final Color? color;
  final Color? pressedColor;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: diameter,
          height: diameter,
          child: FrostedGlass(
            radius: diameter / 2,
            blur: blur,
            opacity: opacity,
            child: const SizedBox.expand(),
          ),
        ),
        IosIconButton(
          icon: icon,
          builder: builder,
          onTap: onTap,
          onLongPress: onLongPress,
          size: size,
          padding: padding,
          minSize: diameter,
          visualSize: diameter,
          shape: BoxShape.circle,
          borderRadius: diameter / 2,
          semanticLabel: semanticLabel,
          tooltip: tooltip,
          enabled: enabled,
          color: color,
          pressedColor: pressedColor,
        ),
      ],
    );
  }
}
