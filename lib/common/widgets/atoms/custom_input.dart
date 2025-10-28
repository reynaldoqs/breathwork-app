import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

class CustomInput extends StatefulWidget {
  final String? hintText;
  final TextEditingController? controller;
  final bool isPassword;

  final TextInputType? keyboardType;
  final Function(String)? onChanged;
  final String? Function(String?)? validator;
  final bool enabled;
  final Color? textColor;
  final Color? iconColor;
  final double? fontSize;
  final FontWeight? fontWeight;
  final double? borderRadius;
  final Color? backgroundColor;
  final List<List<dynamic>>? icon;

  const CustomInput({
    super.key,
    this.hintText,
    this.controller,
    this.isPassword = false,
    this.keyboardType,
    this.onChanged,
    this.validator,
    this.enabled = true,
    this.textColor,
    this.iconColor,
    this.fontSize,
    this.fontWeight,
    this.borderRadius,
    this.backgroundColor,
    this.icon,
  });

  @override
  State<CustomInput> createState() => _CustomInputState();
}

class _CustomInputState extends State<CustomInput> {
  bool _obscureText = true;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
  }

  void _togglePasswordVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final customColors = Theme.of(context).extension<AppCustomColors>()!;

    return Container(
      decoration: BoxDecoration(
        color: widget.backgroundColor ?? customColors.backgroundNormal,
        borderRadius: BorderRadius.circular(widget.borderRadius ?? 14),
      ),
      child: TextFormField(
        controller: widget.controller,
        obscureText: widget.isPassword ? _obscureText : false,
        keyboardType: widget.keyboardType,
        onChanged: widget.onChanged,
        validator: widget.validator,
        enabled: widget.enabled,
        style: TextStyle(
          color: widget.textColor ?? theme.textTheme.bodyLarge?.color,
          fontSize: widget.fontSize ?? 16,
          fontWeight: widget.fontWeight ?? FontWeight.normal,
        ),
        decoration: InputDecoration(
          hintText: widget.hintText,
          hintStyle: TextStyle(
            color: customColors.foregroundWeak.withValues(alpha: 0.8),
            fontSize: widget.fontSize ?? 14,
            fontWeight: FontWeight.normal,
          ),
          prefixIcon: widget.icon != null
              ? Padding(
                  padding: const EdgeInsets.all(10),
                  child: HugeIcon(
                    icon: widget.icon!,
                    color:
                        widget.iconColor ??
                        customColors.foregroundWeak.withValues(alpha: 0.4),
                  ),
                )
              : null,
          suffixIcon: widget.isPassword
              ? IconButton(
                  icon: HugeIcon(
                    icon: _obscureText
                        ? HugeIcons.strokeRoundedViewOff
                        : HugeIcons.strokeRoundedEye,
                    color:
                        widget.iconColor ??
                        customColors.foregroundWeak.withValues(alpha: 0.4),
                    size: 20,
                  ),
                  onPressed: _togglePasswordVisibility,
                )
              : null,
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          errorBorder: InputBorder.none,
          focusedErrorBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: widget.icon != null ? 0 : 16,
            vertical: 16,
          ),
        ),
      ),
    );
  }
}
