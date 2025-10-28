import 'dart:ui';
import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:ai_breathing_app/common/widgets/atoms/app_button.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

class AiBanner extends StatefulWidget {
  final VoidCallback? onPressed;

  const AiBanner({super.key, this.onPressed});

  @override
  State<AiBanner> createState() => _AiBannerState();
}

class _AiBannerState extends State<AiBanner> with TickerProviderStateMixin {
  late AnimationController _gradientController;
  late AnimationController _rotationController;
  late Animation<double> _gradientAnimation;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();

    // Primary gradient color animation with reverse for seamless loop
    _gradientController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat(reverse: true);

    _gradientAnimation = CurvedAnimation(
      parent: _gradientController,
      curve: Curves.easeInOutSine,
    );

    // Secondary rotation animation for dynamic effect
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat(reverse: true);

    _rotationAnimation = Tween<double>(begin: -0.5, end: 0.5).animate(
      CurvedAnimation(parent: _rotationController, curve: Curves.easeInOutSine),
    );
  }

  List<Color> _buildGradientColors(BuildContext context, double t) {
    // Use theme colors for a cohesive design
    final primary = Theme.of(context).colorScheme.primary;
    final secondary = Theme.of(context).colorScheme.secondary;
    final tertiary = Theme.of(context).colorScheme.tertiary;

    // Create variants of theme colors
    final primaryLight = Color.lerp(primary, Colors.white, 0.3)!;
    final secondaryLight = Color.lerp(secondary, Colors.white, 0.3)!;
    final primaryDark = Color.lerp(primary, Colors.black, 0.2)!;

    // Create a seamless color cycle using theme colors
    return [
      Color.lerp(primary, secondary, t)!,
      Color.lerp(secondary, primaryLight, t)!,
      Color.lerp(primaryLight, tertiary, t)!,
      Color.lerp(tertiary, secondaryLight, t)!,
      Color.lerp(secondaryLight, primaryDark, t)!,
      Color.lerp(primaryDark, primary, t)!,
    ];
  }

  @override
  void dispose() {
    _gradientController.dispose();
    _rotationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<AppCustomColors>()!;
    return AnimatedBuilder(
      animation: Listenable.merge([_gradientController, _rotationController]),
      builder: (context, child) {
        // Calculate dynamic gradient alignment based on rotation
        final rotationValue = _rotationAnimation.value;
        final beginX = -0.7 + rotationValue;
        final beginY = -0.9 + rotationValue;
        final endX = 0.7 - rotationValue;
        final endY = 0.9 - rotationValue;

        return ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: MediaQuery.of(context).size.width,
            height: 106,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: _buildGradientColors(context, _gradientAnimation.value),
                begin: Alignment(beginX, beginY),
                end: Alignment(endX, endY),
                stops: const [0.0, 0.2, 0.4, 0.6, 0.8, 1.0],
              ),
            ),
            child: Stack(
              children: [
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: customColors.backgroundStrong.withValues(
                        alpha: 0.5,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Build your breathwork with AI",
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(color: customColors.foregroundStrong),
                        ),
                        const SizedBox(height: 12),
                        AppButton(
                          label: "Create breathwork",
                          onPressed: widget.onPressed,
                          fitContent: true,
                          variant: AppButtonVariant.contrast,
                          size: AppButtonSize.sm,
                          icon: HugeIcons.strokeRoundedAiMagic,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
