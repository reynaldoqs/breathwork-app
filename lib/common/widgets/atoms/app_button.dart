import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

enum AppButtonVariant { primary, secondary, contrast, outline, text }

enum AppButtonSize { sm, md, lg }

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final AppButtonSize size;
  final List<List<dynamic>>? icon;
  final bool iconAtEnd;
  final bool isLoading;
  final bool isDisabled;
  final bool fitContent;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? borderColor;
  final double? customBorderRadius;

  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.size = AppButtonSize.md,
    this.icon,
    this.iconAtEnd = false,
    this.isLoading = false,
    this.isDisabled = false,
    this.fitContent = false,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    this.customBorderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final customColors = Theme.of(context).extension<AppCustomColors>()!;

    return SizedBox(
      height: _getButtonHeight(),
      width: fitContent ? null : double.infinity,
      child: _buildButton(theme, customColors, context),
    );
  }

  double _getButtonHeight() {
    return switch (size) {
      AppButtonSize.sm => 32.0,
      AppButtonSize.md => 40.0,
      AppButtonSize.lg => 50.0,
    };
  }

  double _getBorderRadius() {
    if (customBorderRadius != null) return customBorderRadius!;
    
    return switch (size) {
      AppButtonSize.sm => 8.0,
      AppButtonSize.md => 12.0,
      AppButtonSize.lg => 16.0,
    };
  }

  Widget _buildButton(
    ThemeData theme,
    AppCustomColors customColors,
    BuildContext context,
  ) {
    final child = _buildButtonContent(context);
    final isButtonDisabled = isDisabled || isLoading || onPressed == null;
    final effectiveOnPressed = isButtonDisabled ? null : onPressed;
    final radius = BorderRadius.circular(_getBorderRadius());

    return switch (variant) {
      AppButtonVariant.primary => _buildPrimaryButton(
          effectiveOnPressed,
          child,
          radius,
          isButtonDisabled,
          theme,
        ),
      AppButtonVariant.secondary => _buildSecondaryButton(
          effectiveOnPressed,
          child,
          radius,
          isButtonDisabled,
          customColors,
        ),
      AppButtonVariant.contrast => _buildContrastButton(
          effectiveOnPressed,
          child,
          radius,
          isButtonDisabled,
          customColors,
        ),
      AppButtonVariant.outline => _buildOutlineButton(
          effectiveOnPressed,
          child,
          radius,
          isButtonDisabled,
          customColors,
        ),
      AppButtonVariant.text => _buildTextButton(
          effectiveOnPressed,
          child,
          radius,
          isButtonDisabled,
          theme,
        ),
    };
  }

  Widget _buildPrimaryButton(
    VoidCallback? onPressed,
    Widget child,
    BorderRadius radius,
    bool isButtonDisabled,
    ThemeData theme,
  ) {
    final bgColor = backgroundColor ?? theme.colorScheme.primary;
    final fgColor = foregroundColor ?? Colors.white;

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor:
            isButtonDisabled ? bgColor.withValues(alpha: 0.5) : bgColor,
        foregroundColor:
            isButtonDisabled ? fgColor.withValues(alpha: 0.5) : fgColor,
        elevation: isButtonDisabled ? 0 : 1,
        shape: RoundedRectangleBorder(borderRadius: radius),
      ),
      child: child,
    );
  }

  Widget _buildSecondaryButton(
    VoidCallback? onPressed,
    Widget child,
    BorderRadius radius,
    bool isButtonDisabled,
    AppCustomColors customColors,
  ) {
    final bgColor = backgroundColor ?? customColors.backgroundNormal;
    final fgColor = foregroundColor ?? customColors.foregroundNormal;

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor:
            isButtonDisabled ? bgColor.withValues(alpha: 0.5) : bgColor,
        foregroundColor:
            isButtonDisabled ? fgColor.withValues(alpha: 0.5) : fgColor,
        elevation: isButtonDisabled ? 0 : 1,
        shape: RoundedRectangleBorder(borderRadius: radius),
      ),
      child: child,
    );
  }

  Widget _buildContrastButton(
    VoidCallback? onPressed,
    Widget child,
    BorderRadius radius,
    bool isButtonDisabled,
    AppCustomColors customColors,
  ) {
    final bgColor = backgroundColor ?? customColors.foregroundNormal;
    final fgColor = foregroundColor ?? customColors.backgroundNormal;

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor:
            isButtonDisabled ? bgColor.withValues(alpha: 0.5) : bgColor,
        foregroundColor:
            isButtonDisabled ? fgColor.withValues(alpha: 0.5) : fgColor,
        elevation: isButtonDisabled ? 0 : 1,
        shape: RoundedRectangleBorder(borderRadius: radius),
      ),
      child: child,
    );
  }

  Widget _buildOutlineButton(
    VoidCallback? onPressed,
    Widget child,
    BorderRadius radius,
    bool isButtonDisabled,
    AppCustomColors customColors,
  ) {
    final fgColor = foregroundColor ?? customColors.foregroundNormal;
    final bColor = borderColor ?? fgColor;

    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor:
            isButtonDisabled ? fgColor.withValues(alpha: 0.5) : fgColor,
        side: BorderSide(
          color: isButtonDisabled ? bColor.withValues(alpha: 0.5) : bColor,
        ),
        shape: RoundedRectangleBorder(borderRadius: radius),
      ),
      child: child,
    );
  }

  Widget _buildTextButton(
    VoidCallback? onPressed,
    Widget child,
    BorderRadius radius,
    bool isButtonDisabled,
    ThemeData theme,
  ) {
    final fgColor = foregroundColor ?? theme.primaryColor;

    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor:
            isButtonDisabled ? fgColor.withValues(alpha: 0.5) : fgColor,
        shape: RoundedRectangleBorder(borderRadius: radius),
      ),
      child: child,
    );
  }

  Widget _buildButtonContent(BuildContext context) {
    final fontSize = _getFontSize();
    final iconSize = _getIconSize();
    final customColors = Theme.of(context).extension<AppCustomColors>()!;

    // Show loading indicator when loading
    if (isLoading) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: iconSize,
            height: iconSize,
            child: CircularProgressIndicator(
              strokeWidth: 2.0,
              color: customColors.foregroundWeak.withValues(alpha: 0.5),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            label,
            style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w600),
          ),
        ],
      );
    }

    if (icon == null) {
      return Text(
        label,
        style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w600),
      );
    }

    final iconWidget = HugeIcon(icon: icon!, size: iconSize);
    final textWidget = Text(
      label,
      style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w600),
    );

    if (iconAtEnd) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [textWidget, const SizedBox(width: 8), iconWidget],
      );
    } else {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [iconWidget, const SizedBox(width: 8), textWidget],
      );
    }
  }

  double _getFontSize() {
    return switch (size) {
      AppButtonSize.sm => 12.0,
      AppButtonSize.md => 14.0,
      AppButtonSize.lg => 16.0,
    };
  }

  double _getIconSize() {
    return switch (size) {
      AppButtonSize.sm => 16.0,
      AppButtonSize.md => 18.0,
      AppButtonSize.lg => 20.0,
    };
  }
}
