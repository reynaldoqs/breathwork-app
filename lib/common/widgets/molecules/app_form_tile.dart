import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:ai_breathing_app/common/widgets/atoms/gap.dart';
import 'package:flutter/material.dart';

enum AppFormTileType { switchTile, custom, radioTile, sliderTile }

class AppFormTile extends StatelessWidget {
  final String title;
  final String? description;
  final AppFormTileType type;
  final Widget? customContent;

  // Switch specific properties
  final bool? switchValue;
  final ValueChanged<bool>? onSwitchChanged;

  // Radio specific properties
  final dynamic radioValue;
  final bool? isSelected;

  // Slider specific properties
  final double? sliderValue;
  final ValueChanged<double>? onSliderChanged;
  final double? sliderMin;
  final double? sliderMax;
  final int? sliderDivisions;

  // Styling
  final Color? titleColor;
  final EdgeInsetsGeometry? padding;
  final bool disabled;

  const AppFormTile({
    super.key,
    required this.title,
    this.description,
    required this.type,
    this.customContent,
    this.switchValue,
    this.onSwitchChanged,
    this.radioValue,
    this.isSelected,
    this.sliderValue,
    this.onSliderChanged,
    this.sliderMin,
    this.sliderMax,
    this.sliderDivisions,
    this.titleColor,
    this.padding,
    this.disabled = false,
  });

  /// Factory constructor for switch tile
  factory AppFormTile.switchTile({
    required String title,
    required String? description,
    required bool value,
    required ValueChanged<bool> onChanged,
    bool disabled = false,
    Color? backgroundColor,
    Color? titleColor,
    Color? subtitleColor,
    EdgeInsetsGeometry? padding,
  }) {
    return AppFormTile(
      title: title,
      description: description,
      type: AppFormTileType.switchTile,
      switchValue: value,
      onSwitchChanged: onChanged,
      titleColor: titleColor,
      padding: padding,
      disabled: disabled,
    );
  }

  /// Factory constructor for radio tile
  factory AppFormTile.radioTile({
    required String title,
    required dynamic value,
    required bool isSelected,
    bool disabled = false,
    Color? titleColor,
    Color? activeColor,
    EdgeInsetsGeometry? padding,
  }) {
    return AppFormTile(
      title: title,
      type: AppFormTileType.radioTile,
      radioValue: value,
      isSelected: isSelected,
      titleColor: titleColor,
      padding: padding,
      disabled: disabled,
    );
  }

  /// Factory constructor for slider tile
  factory AppFormTile.sliderTile({
    required String title,
    String? description,
    required double value,
    required ValueChanged<double> onChanged,
    bool disabled = false,
    double min = 0.0,
    double max = 1.0,
    int? divisions,
    Color? titleColor,
    EdgeInsetsGeometry? padding,
  }) {
    return AppFormTile(
      title: title,
      description: description,
      type: AppFormTileType.sliderTile,
      sliderValue: value,
      onSliderChanged: onChanged,
      sliderMin: min,
      sliderMax: max,
      sliderDivisions: divisions,
      titleColor: titleColor,
      padding: padding,
      disabled: disabled,
    );
  }

  /// Factory constructor for custom content
  factory AppFormTile.custom({
    required String title,
    required String? description,
    required Widget child,
    bool disabled = false,
    Color? titleColor,
    EdgeInsetsGeometry? padding,
  }) {
    return AppFormTile(
      title: title,
      type: AppFormTileType.custom,
      customContent: child,
      titleColor: titleColor,
      padding: padding,
      disabled: disabled,
    );
  }

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<AppCustomColors>()!;

    return Container(
      padding: padding ?? EdgeInsets.zero,
      child: type == AppFormTileType.switchTile
          ? _buildSwitchContent(context, customColors)
          : type == AppFormTileType.radioTile
          ? _buildRadioContent(context, customColors)
          : type == AppFormTileType.sliderTile
          ? _buildSliderContent(context, customColors)
          : _buildCustomContent(context, customColors),
    );
  }

  Widget _buildSliderContent(
    BuildContext context,
    AppCustomColors customColors,
  ) {
    final effectiveOpacity = disabled ? 0.4 : 1.0;
    return Opacity(
      opacity: effectiveOpacity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: titleColor ?? customColors.foregroundStrong,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '${(sliderValue! * 100).toInt()}%',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: titleColor ?? customColors.foregroundStrong,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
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
          Slider(
            value: sliderValue!,
            onChanged: disabled ? null : onSliderChanged,
            min: sliderMin ?? 0.0,
            max: sliderMax ?? 1.0,
            divisions: sliderDivisions,
            activeColor: customColors.mauve,
            inactiveColor: customColors.backgroundNormal.withValues(alpha: 0.3),
          ),
        ],
      ),
    );
  }

  Widget _buildSwitchContent(
    BuildContext context,
    AppCustomColors customColors,
  ) {
    final effectiveOpacity = disabled ? 0.4 : 1.0;
    return Opacity(
      opacity: effectiveOpacity,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: titleColor ?? customColors.foregroundStrong,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (description != null) ...[
                  const Gap(2),
                  Text(
                    description!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: (titleColor ?? customColors.backgroundNormal)
                          .withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ],
            ),
          ),
          Switch(
            value: switchValue!,
            onChanged: disabled ? null : onSwitchChanged,
            activeThumbColor: customColors.mauve,
            trackOutlineWidth: WidgetStateProperty.all(0),
          ),
        ],
      ),
    );
  }

  Widget _buildRadioContent(
    BuildContext context,
    AppCustomColors customColors,
  ) {
    final effectiveOpacity = disabled ? 0.4 : 1.0;
    return Opacity(
      opacity: effectiveOpacity,
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: titleColor ?? customColors.foregroundStrong,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          IgnorePointer(
            ignoring: disabled,
            child: Radio<dynamic>(
              value: radioValue,
              activeColor: titleColor ?? customColors.foregroundStrong,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomContent(
    BuildContext context,
    AppCustomColors customColors,
  ) {
    final effectiveOpacity = disabled ? 0.4 : 1.0;
    return Opacity(
      opacity: effectiveOpacity,
      child: IgnorePointer(
        ignoring: disabled,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              flex: 1,
              child: Text(
                title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: titleColor ?? customColors.foregroundStrong,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Expanded(flex: 1, child: customContent!),
          ],
        ),
      ),
    );
  }
}
