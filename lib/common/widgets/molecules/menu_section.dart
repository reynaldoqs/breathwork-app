import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:ai_breathing_app/common/widgets/atoms/gap.dart';
import 'package:flutter/material.dart';

class MenuSection extends StatelessWidget {
  const MenuSection({
    super.key,
    this.title,
    this.titleColor,
    required this.children,
    this.description,
    this.backgroundColor,
  });
  final String? title;
  final String? description;
  final Color? titleColor;
  final List<Widget> children;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    final textStyles = Theme.of(context).textTheme;
    final customColors = Theme.of(context).extension<AppCustomColors>()!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null)
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Text(
              title!,
              style: textStyles.bodySmall?.copyWith(
                color: titleColor ?? customColors.foregroundFaint,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        if (title != null) Gap(6),
        Container(
          decoration: BoxDecoration(
            color: backgroundColor ?? customColors.backgroundNormal,
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 6),
          child: Column(children: children),
        ),
        if (description != null) Gap(6),
        if (description != null)
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Text(
              description!,
              style: textStyles.labelSmall?.copyWith(
                color: customColors.foregroundFaint,
              ),
            ),
          ),
      ],
    );
  }
}
