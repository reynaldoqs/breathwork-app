import 'package:ai_breathing_app/features/breathwork/domain/entities/breathwork_session.dart';
import 'package:ai_breathing_app/features/breathwork/presentation/providers/breathwork_session_provider.dart';
import 'package:ai_breathing_app/features/breathwork/presentation/providers/breathwork_settings_provider.dart';
import 'package:ai_breathing_app/features/breathwork/presentation/providers/breathwork_vibration_provider.dart';
import 'package:ai_breathing_app/features/breathwork/presentation/providers/breathwork_voice_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BreathworkFeedbackListener extends ConsumerWidget {
  final Widget child;

  const BreathworkFeedbackListener({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsAsync = ref.watch(breathworkSettingsProvider);
    ref.listen(breathworkSessionProvider, (previous, next) {
      final prevPhase = previous?.currentPhaseName;
      final currentPhase = next.currentPhaseName;
      final prevStatus = previous?.currentSession?.status;
      final currentStatus = next.currentSession?.status;

      final shouldTriggerFeedback =
          (prevPhase != currentPhase &&
              currentStatus == BreathworkSessionStatus.running) ||
          (prevStatus == BreathworkSessionStatus.idle &&
              currentStatus == BreathworkSessionStatus.running);

      if (!shouldTriggerFeedback) return;

      final settings = settingsAsync.value?.settings;
      if (settings == null) return;

      if (settings.soundEnabled) {
        final phasePrompt = settings.phasePrompt(currentPhase);
        ref.read(breathworkVoiceProvider.notifier).speak(phasePrompt);
      }

      if (settings.vibrationEnabled) {
        ref.read(vibrationServiceProvider).vibrate();
      }
    });

    return child;
  }
}
