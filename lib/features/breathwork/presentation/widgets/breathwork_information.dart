import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:ai_breathing_app/common/widgets/atoms/gap.dart';
import 'package:ai_breathing_app/features/breathwork/presentation/providers/breathwork_session_provider.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BreathworkInformation extends ConsumerWidget {
  const BreathworkInformation({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final customColors = Theme.of(context).extension<AppCustomColors>()!;
    final sessionState = ref.watch(breathworkSessionProvider);

    final currentSession = sessionState.currentSession;

    final breathworkCount = currentSession?.breathworks.length ?? 0;
    final currentIndex = (currentSession?.currentBreathworkIndex ?? 0) + 1;
    final showMultiple = breathworkCount > 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (showMultiple)
          Text(
            'Exercise $currentIndex of $breathworkCount',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: customColors.foregroundFaint,
              fontWeight: FontWeight.w500,
            ),
          ),
        Container(
          width: MediaQuery.of(context).size.width * 0.8,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: customColors.backgroundStrong,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Text(
                currentSession?.currentBreathwork.name ?? "",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: customColors.foregroundWeak,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Gap(8),
              Text(
                currentSession?.currentBreathwork.description ?? "",
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: customColors.foregroundFaint,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
