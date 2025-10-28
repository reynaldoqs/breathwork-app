import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:ai_breathing_app/common/widgets/atoms/gap.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

class MenuItem extends StatelessWidget {
  final String title;

  final List<List<dynamic>> icon;
  final VoidCallback? onActionPressed;
  final Widget? customAction;
  final Widget? customIcon;
  final String? subtitle;

  const MenuItem({
    super.key,
    required this.title,
    this.icon = const [],
    this.onActionPressed,
    this.customAction,
    this.customIcon,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final textStyles = Theme.of(context).textTheme;
    final customColors = Theme.of(context).extension<AppCustomColors>()!;
    return Padding(
      padding: const EdgeInsets.only(left: 12, right: 6),
      child: Row(
        children: [
          customIcon ??
              HugeIcon(
                icon: icon,
                color: customColors.foregroundNormal,
                size: 20,
              ),
          Gap(8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: textStyles.bodyMedium?.copyWith(
                    color: customColors.foregroundStrong,
                  ),
                ),
                if (subtitle != null) Gap(4),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    style: textStyles.bodySmall?.copyWith(
                      color: customColors.foregroundWeak,
                    ),
                  ),
              ],
            ),
          ),
          customAction ??
              IconButton(
                icon: HugeIcon(icon: HugeIcons.strokeRoundedArrowRight01),
                onPressed: onActionPressed,
              ),
        ],
      ),
    );
  }
}
