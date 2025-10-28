import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:ai_breathing_app/common/widgets/atoms/app_button.dart';
import 'package:ai_breathing_app/common/widgets/atoms/gap.dart';
import 'package:flutter/material.dart';

class AppButtonGroupOption<T> {
  final String label;
  final T value;

  const AppButtonGroupOption({required this.label, required this.value});
}

class AppButtonGroup<T> extends StatelessWidget {
  final String title;
  final String? description;
  final List<AppButtonGroupOption<T>> options;
  final T groupValue;
  final ValueChanged<T?> onChanged;
  final Color? titleColor;
  final Color? activeColor;
  final double spacing;

  const AppButtonGroup({
    super.key,
    required this.title,
    this.description,
    required this.options,
    required this.groupValue,
    required this.onChanged,
    this.titleColor,
    this.activeColor,
    this.spacing = 8.0,
  });

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<AppCustomColors>()!;

    return RadioGroup<T>(
      groupValue: groupValue,
      onChanged: onChanged,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: titleColor ?? customColors.backgroundNormal,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (description != null) ...[
            const Gap(2),
            Text(
              description!,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: (titleColor ?? customColors.backgroundNormal).withValues(
                  alpha: 0.7,
                ),
              ),
            ),
          ],
          Gap(description != null ? 8 : 6),
          Wrap(
            spacing: spacing,
            runSpacing: spacing,
            children: [
              ...options.asMap().entries.map((entry) {
                final option = entry.value;
                return AppButton(
                  size: AppButtonSize.sm,
                  label: option.label,
                  fitContent: true,
                  borderColor: customColors.backgroundFaint,
                  foregroundColor: option.value == groupValue
                      ? customColors.foregroundNormal
                      : customColors.backgroundFaint,
                  variant: option.value == groupValue
                      ? AppButtonVariant.secondary
                      : AppButtonVariant.outline,
                  onPressed: () => onChanged(option.value),
                );
              }),
            ],
          ),
        ],
      ),
    );
  }
}
