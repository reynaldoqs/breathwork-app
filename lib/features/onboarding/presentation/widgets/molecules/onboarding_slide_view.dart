import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:ai_breathing_app/common/widgets/atoms/animated_entry.dart';
import 'package:ai_breathing_app/common/widgets/atoms/gap.dart';
import 'package:ai_breathing_app/features/onboarding/domain/entities/onboarding_slide.dart';
import 'package:flutter/material.dart';

class OnboardingSlideView extends StatelessWidget {
  const OnboardingSlideView({super.key, required this.slide});
  final OnboardingSlide slide;

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<AppCustomColors>()!;
    final textStyles = Theme.of(context).textTheme;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Gap(96),
        AnimatedEntry(
          type: AnimatedEntryType.fadeIn,
          delay: const Duration(milliseconds: 500),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 64),
            child: Column(
              children: [
                Text(
                  slide.title,
                  style: textStyles.displayMedium?.copyWith(
                    color: customColors.foregroundStrong,
                    fontWeight: FontWeight.w900,
                    height: 1,
                  ),
                  textAlign: TextAlign.center,
                ),
                const Gap(16),
                Text(
                  slide.description,
                  style: textStyles.bodyMedium?.copyWith(
                    color: customColors.foregroundWeak,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
        const Spacer(),
        AnimatedEntry(
          type: AnimatedEntryType.fadeIn,
          child: Image.asset(slide.image, height: 450),
        ),
        const Gap(32),
      ],
    );
  }
}
