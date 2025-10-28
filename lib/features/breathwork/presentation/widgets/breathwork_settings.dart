import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:ai_breathing_app/common/widgets/atoms/gap.dart';
import 'package:ai_breathing_app/common/widgets/molecules/app_button_group.dart';
import 'package:ai_breathing_app/common/widgets/molecules/app_form_tile.dart';
import 'package:ai_breathing_app/core/constants/voice_prompt_constants.dart';
import 'package:ai_breathing_app/features/breathwork/domain/entities/breathwork_settings.dart';
import 'package:ai_breathing_app/features/breathwork/presentation/providers/breathwork_settings_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BreathworkSettings extends ConsumerWidget {
  const BreathworkSettings({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final customColors = Theme.of(context).extension<AppCustomColors>()!;

    final asyncSettingsState = ref.watch(breathworkSettingsProvider);

    return asyncSettingsState.when(
      data: (settingsState) {
        final settings = settingsState.settings;

        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppFormTile.switchTile(
                title: 'Enable Vibration',
                description: 'Vibrate during breathing',
                value: settings?.vibrationEnabled ?? false,
                onChanged: (value) {
                  ref
                      .read(breathworkSettingsProvider.notifier)
                      .setVibrationEnabled(value);
                },
                titleColor: customColors.backgroundNormal,
              ),
              const Gap(20),
              AppFormTile.switchTile(
                title: 'Enable Sound',
                description: 'Play voice instructions during breathing',
                value: settings?.soundEnabled ?? false,
                onChanged: (value) {
                  ref
                      .read(breathworkSettingsProvider.notifier)
                      .setSoundEnabled(value);
                },
                titleColor: customColors.backgroundNormal,
              ),
              const Gap(20),
              Column(
                children: [
                  AppFormTile.sliderTile(
                    title: 'Volume',
                    value: settings?.soundVolume ?? 1.0,
                    disabled: !(settings?.soundEnabled ?? false),
                    onChanged: (value) {
                      ref
                          .read(breathworkSettingsProvider.notifier)
                          .setSoundVolume(value);
                    },
                    titleColor: customColors.backgroundNormal,
                  ),
                ],
              ),
              const Gap(20),
              // Voice Section
              AppButtonGroup<String>(
                title: 'Voice Type',
                options: const [
                  AppButtonGroupOption(label: 'Female Voice', value: 'female'),
                  AppButtonGroupOption(label: 'Male Voice', value: 'male'),
                ],
                groupValue: settings?.soundVoiceType.name ?? 'female',
                onChanged: (value) {
                  final voiceType = value == 'female'
                      ? VoiceType.female
                      : VoiceType.male;
                  ref
                      .read(breathworkSettingsProvider.notifier)
                      .setSoundVoiceType(voiceType);
                },
                titleColor: customColors.backgroundNormal,
              ),
              const Gap(20),
              AppButtonGroup<String>(
                title: 'Voice Prompt',
                description: 'Select the voice prompt for each phase',
                options: const [
                  AppButtonGroupOption(
                    label: 'Inhale - Hold - Exhale',
                    value: VoicePromptConstants.inhaleHoldExhale,
                  ),
                  AppButtonGroupOption(
                    label: 'In - Hold - Out',
                    value: VoicePromptConstants.inHoldOut,
                  ),
                  AppButtonGroupOption(
                    label: 'Breath In - Hold - Breath Out',
                    value: VoicePromptConstants.breathInHoldBreathOut,
                  ),
                ],
                groupValue:
                    settings?.soundVoicePrompt ??
                    VoicePromptConstants.defaultPrompt,
                onChanged: (value) {
                  ref
                      .read(breathworkSettingsProvider.notifier)
                      .setSoundVoicePrompt(value!);
                },
                titleColor: customColors.backgroundNormal,
              ),
              const Gap(20),
            ],
          ),
        );
      },
      loading: () {
        return const Center(child: CircularProgressIndicator());
      },
      error: (error, stack) {
        return Center(
          child: Text(
            'Error: $error',
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(color: customColors.amber),
          ),
        );
      },
    );
  }
}
