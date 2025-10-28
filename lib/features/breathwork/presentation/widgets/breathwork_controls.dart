import 'package:ai_breathing_app/common/widgets/atoms/app_button.dart';
import 'package:ai_breathing_app/common/widgets/atoms/atoms.dart';
import 'package:ai_breathing_app/features/breathwork/presentation/providers/breathwork_session_provider.dart';
import 'package:ai_breathing_app/features/breathwork/presentation/providers/breathwork_settings_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hugeicons/hugeicons.dart';

class BreathworkControls extends ConsumerWidget {
  const BreathworkControls({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sessionState = ref.watch(breathworkSessionProvider);
    final asyncSettingsState = ref.watch(breathworkSettingsProvider);

    return asyncSettingsState.when(
      data: (data) {
        final settings = data.settings!;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AppCircleIconButton(
                icon: HugeIcons.strokeRoundedAudioWave01,
                onPressed: () {
                  final nextState = !settings.vibrationEnabled;
                  ref
                      .read(breathworkSettingsProvider.notifier)
                      .setVibrationEnabled(nextState);
                },
                active: settings.vibrationEnabled,
              ),
              AppButton(
                label: _getButtonLabel(sessionState),
                onPressed: _getButtonAction(
                  sessionState,
                  ref.read(breathworkSessionProvider.notifier),
                ),
                size: AppButtonSize.lg,
                icon: _getButtonIcon(sessionState),
                fitContent: true,
              ),
              AppCircleIconButton(
                icon: HugeIcons.strokeRoundedVolumeHigh,
                onPressed: () {
                  final nextState = !settings.soundEnabled;
                  ref
                      .read(breathworkSettingsProvider.notifier)
                      .setSoundEnabled(nextState);
                },
                active: settings.soundEnabled,
              ),
            ],
          ),
        );
      },
      loading: () {
        return const Center(child: CircularProgressIndicator());
      },
      error: (error, _) {
        return Center(child: Text(error.toString()));
      },
    );
  }

  String _getButtonLabel(BreathworkSessionState sessionState) {
    if (sessionState.isOngoing) return 'Pause';
    if (sessionState.isPaused) return 'Resume';
    if (sessionState.isCompleted) return 'Restart';
    if (sessionState.isIdle) return 'Start';
    return '';
  }

  List<List<dynamic>> _getButtonIcon(BreathworkSessionState sessionState) {
    if (sessionState.isOngoing) return HugeIcons.strokeRoundedPause;
    if (sessionState.isPaused) return HugeIcons.strokeRoundedPlay;
    if (sessionState.isCompleted) return HugeIcons.strokeRoundedPlay;
    if (sessionState.isIdle) return HugeIcons.strokeRoundedPlay;
    return HugeIcons.strokeRoundedPlay;
  }

  VoidCallback _getButtonAction(
    BreathworkSessionState sessionState,
    BreathworkSessionNotifier controller,
  ) {
    if (sessionState.isOngoing) return controller.pauseSession;
    if (sessionState.isPaused) return controller.resumeSession;
    if (sessionState.isCompleted) return controller.restartSession;
    if (sessionState.isIdle) return controller.startSession;
    return () {};
  }
}
