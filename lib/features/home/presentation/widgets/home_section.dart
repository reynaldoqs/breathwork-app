import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:ai_breathing_app/common/widgets/atoms/gap.dart';
import 'package:flutter/material.dart';

class HomeSection extends StatelessWidget {
  final String title;
  final String? description;
  final Widget child;
  final List<Widget>? tags;
  final EdgeInsets padding;
  final EdgeInsets infoPadding;

  const HomeSection({
    super.key,
    required this.title,
    this.description,
    required this.child,
    this.tags,
    this.padding = EdgeInsets.zero,
    this.infoPadding = EdgeInsets.zero,
  });

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<AppCustomColors>()!;
    return Padding(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: infoPadding,
            child: Row(
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: customColors.foregroundStrong,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (tags != null) Gap(4),
                if (tags != null) ...tags!,
              ],
            ),
          ),
          if (description != null) Gap(2),
          if (description != null)
            Text(
              description!,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(
                  context,
                ).extension<AppCustomColors>()!.foregroundFaint,
              ),
            ),
          Gap(8),
          child,
        ],
      ),
    );
  }
}
