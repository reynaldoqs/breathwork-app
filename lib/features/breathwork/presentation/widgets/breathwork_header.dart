import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:ai_breathing_app/common/widgets/atoms/app_bottom_sheet.dart';
import 'package:ai_breathing_app/features/breathwork/presentation/providers/breathwork_session_provider.dart';
import 'package:ai_breathing_app/features/breathwork/presentation/widgets/breathwork_settings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hugeicons/hugeicons.dart';

class BreathworkHeader extends ConsumerWidget {
  const BreathworkHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final customColors = Theme.of(context).extension<AppCustomColors>()!;
    final sessionState = ref.watch(breathworkSessionProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Good Evening \nCarlos',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: customColors.foregroundStrong,
            ),
          ),
          IconButton(
            icon: const HugeIcon(
              icon: HugeIcons.strokeRoundedSettings01,
              size: 24,
            ),
            onPressed: () {
              if (sessionState.isOngoing) {
                ref.read(breathworkSessionProvider.notifier).pauseSession();
              }
              AppBottomSheet.show(
                context: context,
                title: 'Settings',
                subtitle: 'Adjust your breathwork settings',
                child: const BreathworkSettings(),
              );
            },
          ),
        ],
      ),
    );
  }
}
