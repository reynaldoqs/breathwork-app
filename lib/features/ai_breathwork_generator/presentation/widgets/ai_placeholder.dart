import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:ai_breathing_app/common/widgets/atoms/atoms.dart';
import 'package:ai_breathing_app/common/widgets/atoms/gradient_text.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

class AiPlaceholder extends StatelessWidget {
  const AiPlaceholder({super.key, required this.customColors});

  final AppCustomColors customColors;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            HugeIcon(
              icon: HugeIcons.strokeRoundedAiMagic,
              size: 48,
              color: Theme.of(context).colorScheme.primary,
            ),
            Gap(24),
            GradientText(text: 'Create your breathwork'),
            Gap(12),
            Text(
              'Describe the breathing exercise you want to create and let AI generate it for you',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: customColors.foregroundFaint,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
