import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:ai_breathing_app/common/widgets/atoms/gap.dart';
import 'package:flutter/material.dart';

class RadioItem<T> extends StatelessWidget {
  final String title;
  final String? subtitle;
  final T value;

  const RadioItem({
    super.key,
    required this.title,
    required this.value,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final textStyles = Theme.of(context).textTheme;
    final customColors = Theme.of(context).extension<AppCustomColors>()!;

    return Padding(
      padding: const EdgeInsets.only(left: 14, right: 6),
      child: Row(
        children: [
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
          Radio<T>(
            value: value,
            activeColor: customColors.foregroundStrong,
            fillColor: WidgetStateProperty.resolveWith<Color>((
              Set<WidgetState> states,
            ) {
              if (states.contains(WidgetState.selected)) {
                return customColors.foregroundStrong;
              }
              return customColors.foregroundWeak;
            }),
          ),
        ],
      ),
    );
  }
}
