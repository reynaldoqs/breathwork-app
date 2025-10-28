import 'package:ai_breathing_app/core/providers/app_providers.dart';
import 'package:ai_breathing_app/features/breathwork/data/datasources/breathwork_sound_config_local_source.dart';
import 'package:ai_breathing_app/features/breathwork/data/repositories/breathwork_settings_repository_impl.dart';
import 'package:ai_breathing_app/features/breathwork/domain/entities/breathwork_settings.dart';
import 'package:ai_breathing_app/features/breathwork/domain/repositories/breathwork_settings_repository.dart';
import 'package:ai_breathing_app/features/breathwork/domain/usecases/get_breathwork_settings.dart';
import 'package:ai_breathing_app/features/breathwork/domain/usecases/set_sound_enabled.dart';
import 'package:ai_breathing_app/features/breathwork/domain/usecases/set_sound_voice_prompt.dart';
import 'package:ai_breathing_app/features/breathwork/domain/usecases/set_sound_voice_type.dart';
import 'package:ai_breathing_app/features/breathwork/domain/usecases/set_sound_volume.dart';
import 'package:ai_breathing_app/features/breathwork/domain/usecases/set_vibration_enabled.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'breathwork_settings_provider.g.dart';

// Repository provider
@riverpod
Future<BreathworkSettingsRepository> breathworkSettingsRepository(
  Ref ref,
) async {
  final prefs = await ref.watch(sharedPreferencesProvider.future);
  return BreathworkSettingsRepositoryImpl(
    localSource: BreathworkSettingsLocalSourceImpl(sharedPreferences: prefs),
  );
}

// Use case providers
@riverpod
Future<GetBreathworkSettingsUseCase> getBreathworkSettings(Ref ref) async {
  final repository = await ref.watch(
    breathworkSettingsRepositoryProvider.future,
  );
  return GetBreathworkSettingsUseCase(repository);
}

@riverpod
Future<SetSoundVolumeUseCase> setSoundVolume(Ref ref) async {
  final repository = await ref.watch(
    breathworkSettingsRepositoryProvider.future,
  );
  return SetSoundVolumeUseCase(repository);
}

@riverpod
Future<SetSoundEnabledUseCase> setSoundEnabled(Ref ref) async {
  final repository = await ref.watch(
    breathworkSettingsRepositoryProvider.future,
  );
  return SetSoundEnabledUseCase(repository);
}

@riverpod
Future<SetSoundVoiceTypeUseCase> setSoundVoiceType(Ref ref) async {
  final repository = await ref.watch(
    breathworkSettingsRepositoryProvider.future,
  );
  return SetSoundVoiceTypeUseCase(repository);
}

@riverpod
Future<SetSoundVoicePromptUseCase> setSoundVoicePrompt(Ref ref) async {
  final repository = await ref.watch(
    breathworkSettingsRepositoryProvider.future,
  );
  return SetSoundVoicePromptUseCase(repository);
}

@riverpod
Future<SetVibrationEnabledUseCase> setVibrationEnabled(Ref ref) async {
  final repository = await ref.watch(
    breathworkSettingsRepositoryProvider.future,
  );
  return SetVibrationEnabledUseCase(repository);
}

// Notifier for managing sound config
class BreathworkSettingsState {
  final bool isLoading;
  final BreathworkSettings? settings;
  final String? error;

  BreathworkSettingsState({required this.isLoading, this.settings, this.error});

  BreathworkSettingsState copyWith({
    bool? isLoading,
    BreathworkSettings? settings,
    String? error,
  }) {
    return BreathworkSettingsState(
      isLoading: isLoading ?? this.isLoading,
      settings: settings ?? this.settings,
      error: error ?? this.error,
    );
  }
}

@riverpod
class BreathworkSettingsNotifier extends _$BreathworkSettingsNotifier {
  @override
  Future<BreathworkSettingsState> build() async {
    final useCase = await ref.read(getBreathworkSettingsProvider.future);
    final result = await useCase.call();
    return result.fold(
      (failure) =>
          BreathworkSettingsState(isLoading: false, error: failure.message),
      (settings) =>
          BreathworkSettingsState(isLoading: false, settings: settings),
    );
  }

  Future<void> _optimisticUpdate<T>({
    required BreathworkSettings Function(BreathworkSettings current)
    updateSettings,
    required Future<dynamic> Function() execute,
  }) async {
    final previousState = state;

    state.whenData((currentState) {
      if (currentState.settings != null) {
        final updatedSettings = updateSettings(currentState.settings!);
        state = AsyncValue.data(
          currentState.copyWith(settings: updatedSettings),
        );
      }
    });

    final result = await execute();

    state = result.fold(
      (failure) {
        return previousState.whenData(
          (prev) => prev.copyWith(error: failure.message),
        );
      },
      (settings) => AsyncValue.data(
        BreathworkSettingsState(isLoading: false, settings: settings),
      ),
    );
  }

  Future<void> getSettings() async {
    state = const AsyncValue.loading();
    final useCase = await ref.read(getBreathworkSettingsProvider.future);
    final result = await useCase.call();
    state = result.fold(
      (failure) => AsyncValue.data(
        BreathworkSettingsState(isLoading: false, error: failure.message),
      ),
      (settings) => AsyncValue.data(
        BreathworkSettingsState(isLoading: false, settings: settings),
      ),
    );
  }

  Future<void> setSoundVolume(double volume) async {
    await _optimisticUpdate(
      updateSettings: (current) => BreathworkSettings(
        soundVolume: volume,
        soundEnabled: current.soundEnabled,
        soundLanguage: current.soundLanguage,
        soundVoiceType: current.soundVoiceType,
        soundVoicePrompt: current.soundVoicePrompt,
        soundSpeechRate: current.soundSpeechRate,
        soundPitch: current.soundPitch,
        vibrationEnabled: current.vibrationEnabled,
      ),
      execute: () async {
        final useCase = await ref.read(setSoundVolumeProvider.future);
        return await useCase.call(volume);
      },
    );
  }

  Future<void> setSoundEnabled(bool enabled) async {
    await _optimisticUpdate(
      updateSettings: (current) => BreathworkSettings(
        soundVolume: current.soundVolume,
        soundEnabled: enabled,
        soundLanguage: current.soundLanguage,
        soundVoiceType: current.soundVoiceType,
        soundVoicePrompt: current.soundVoicePrompt,
        soundSpeechRate: current.soundSpeechRate,
        soundPitch: current.soundPitch,
        vibrationEnabled: current.vibrationEnabled,
      ),
      execute: () async {
        final useCase = await ref.read(setSoundEnabledProvider.future);
        return await useCase(enabled);
      },
    );
  }

  Future<void> setSoundVoiceType(VoiceType voiceType) async {
    await _optimisticUpdate(
      updateSettings: (current) => BreathworkSettings(
        soundVolume: current.soundVolume,
        soundEnabled: current.soundEnabled,
        soundLanguage: current.soundLanguage,
        soundVoiceType: voiceType,
        soundVoicePrompt: current.soundVoicePrompt,
        soundSpeechRate: current.soundSpeechRate,
        soundPitch: current.soundPitch,
        vibrationEnabled: current.vibrationEnabled,
      ),
      execute: () async {
        final useCase = await ref.read(setSoundVoiceTypeProvider.future);
        return await useCase.call(voiceType);
      },
    );
  }

  Future<void> setSoundVoicePrompt(String voicePrompt) async {
    await _optimisticUpdate(
      updateSettings: (current) => BreathworkSettings(
        soundVolume: current.soundVolume,
        soundEnabled: current.soundEnabled,
        soundLanguage: current.soundLanguage,
        soundVoiceType: current.soundVoiceType,
        soundVoicePrompt: voicePrompt,
        soundSpeechRate: current.soundSpeechRate,
        soundPitch: current.soundPitch,
        vibrationEnabled: current.vibrationEnabled,
      ),
      execute: () async {
        final useCase = await ref.read(setSoundVoicePromptProvider.future);
        return await useCase.call(voicePrompt);
      },
    );
  }

  Future<void> setVibrationEnabled(bool enabled) async {
    await _optimisticUpdate(
      updateSettings: (current) => BreathworkSettings(
        soundVolume: current.soundVolume,
        soundEnabled: current.soundEnabled,
        soundLanguage: current.soundLanguage,
        soundVoiceType: current.soundVoiceType,
        soundVoicePrompt: current.soundVoicePrompt,
        soundSpeechRate: current.soundSpeechRate,
        soundPitch: current.soundPitch,
        vibrationEnabled: enabled,
      ),
      execute: () async {
        final useCase = await ref.read(setVibrationEnabledProvider.future);
        return await useCase(enabled);
      },
    );
  }
}
