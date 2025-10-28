import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:flutter/material.dart';

enum GradientVariant {
  topRightToBottom,
  topLeftDiagonal,
  leftToRight,
  radialCenter,
  radialTopLeft,
  radialTopRight,
  bottomToTop,
  sweepCircular,
}

class GradientBackground extends StatelessWidget {
  const GradientBackground({
    super.key,
    this.variant = GradientVariant.topRightToBottom,
    this.child,
  });

  final GradientVariant variant;

  final Widget? child;

  Gradient _getGradient(AppCustomColors customColors) {
    final colors = customColors.mainGradient;
    final stops = [0.0, 0.5, 1.0];

    switch (variant) {
      case GradientVariant.topRightToBottom:
        return LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomCenter,
          colors: colors,
          stops: [0.0, 0.1, 0.4],
        );

      case GradientVariant.topLeftDiagonal:
        return LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
          stops: stops,
        );

      case GradientVariant.leftToRight:
        return LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: colors,
          stops: stops,
        );

      case GradientVariant.radialCenter:
        return RadialGradient(
          center: Alignment.center,
          radius: 1.5,
          colors: colors,
          stops: [0.0, 0.2, 0.6],
        );

      case GradientVariant.radialTopLeft:
        return RadialGradient(
          center: Alignment.topLeft,
          radius: 2.0,
          colors: colors,
          stops: stops,
        );

      case GradientVariant.radialTopRight:
        return RadialGradient(
          center: Alignment.topRight,
          radius: 2.0,
          colors: colors,
          stops: stops,
        );

      case GradientVariant.bottomToTop:
        return LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: colors,
          stops: stops,
        );

      case GradientVariant.sweepCircular:
        return SweepGradient(
          center: Alignment.center,
          startAngle: 0.0,
          endAngle: 3.14 * 2,
          colors: [
            customColors.mainGradient[0].withValues(alpha: 0.1),
            customColors.mainGradient[1].withValues(alpha: 0.1),
            customColors.mainGradient[2].withValues(alpha: 0.1),
            customColors.mainGradient[1].withValues(alpha: 0.1),
            customColors.mainGradient[0].withValues(alpha: 0.1),
          ],
          stops: [0.0, 0.2, 0.4, 0.6, 0.8],
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<AppCustomColors>();
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(gradient: _getGradient(customColors!)),
      child: child,
    );
  }
}
