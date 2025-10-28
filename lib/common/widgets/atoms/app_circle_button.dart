import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

class AppCircleIconButton extends StatelessWidget {
  final List<List<dynamic>> icon;
  final VoidCallback? onPressed;
  final double size;
  final double iconSize;
  final bool enabled;
  final bool? active;

  const AppCircleIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.size = 56,
    this.iconSize = 24,
    this.enabled = true,
    this.active = true,
  });

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<AppCustomColors>()!;
    final isDisabled = !enabled || onPressed == null;

    return InkWell(
      borderRadius: BorderRadius.circular(size / 2),
      onTap: isDisabled ? null : onPressed,
      child: Opacity(
        opacity: isDisabled || active == false ? 0.4 : 1.0,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: isDisabled
                  ? customColors.foregroundFaint
                  : customColors.foregroundNormal,
              width: 1.5,
            ),
            color: customColors.backgroundStrong.withValues(
              alpha: 0.0,
            ), // transparent background
          ),
          child: Center(
            child: HugeIcon(
              icon: icon,
              size: iconSize,
              color: isDisabled
                  ? customColors.foregroundFaint
                  : customColors.foregroundNormal,
            ),
          ),
        ),
      ),
    );
  }
}
