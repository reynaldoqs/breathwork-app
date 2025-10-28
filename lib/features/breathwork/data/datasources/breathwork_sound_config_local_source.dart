import 'package:ai_breathing_app/core/constants/voice_prompt_constants.dart';
import 'package:ai_breathing_app/features/breathwork/data/models/breathwork_settings_model.dart';
import 'package:ai_breathing_app/features/breathwork/domain/entities/breathwork_settings.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

abstract class BreathworkSettingsLocalSource {
  Future<BreathworkSettingsModel> getSettings();
  Future<BreathworkSettings> setVolume(double volume);
  Future<BreathworkSettings> setVoiceType(VoiceType voiceType);
  Future<BreathworkSettings> setVoiceLanguage(String language);
  Future<BreathworkSettings> setVoicePrompt(String voicePrompts);
  Future<BreathworkSettings> setVoiceSpeechRate(double speechRate);
  Future<BreathworkSettings> setVoicePitch(double pitch);
  Future<BreathworkSettings> setSoundEnabled(bool enabled);
  Future<BreathworkSettings> setVibrationEnabled(bool enabled);
}

class BreathworkSettingsLocalSourceImpl
    implements BreathworkSettingsLocalSource {
  final SharedPreferences sharedPreferences;
  static final String _breathworkSoundConfigKey = 'breathwork_settings_001';

  BreathworkSettingsLocalSourceImpl({required this.sharedPreferences});

  @override
  Future<BreathworkSettingsModel> getSettings() async {
    final settingsJson = sharedPreferences.getString(_breathworkSoundConfigKey);
    if (settingsJson != null) {
      return BreathworkSettingsModel.fromJson(jsonDecode(settingsJson));
    }
    return BreathworkSettingsModel(
      soundVolume: 1.0,
      soundEnabled: true,
      soundLanguage: 'en',
      soundVoiceType: VoiceType.female,
      soundVoicePrompt: VoicePromptConstants.defaultPrompt,
      soundSpeechRate: 1.0,
      soundPitch: 1.0,
      vibrationEnabled: false,
    );
  }

  @override
  Future<BreathworkSettings> setVolume(double volume) async {
    final settings = await getSettings();
    await sharedPreferences.setString(
      _breathworkSoundConfigKey,
      jsonEncode(settings.copyWith(soundVolume: volume)),
    );
    return settings.copyWith(soundVolume: volume);
  }

  @override
  Future<BreathworkSettings> setVoiceType(VoiceType voiceType) async {
    final settings = await getSettings();
    await sharedPreferences.setString(
      _breathworkSoundConfigKey,
      jsonEncode(settings.copyWith(soundVoiceType: voiceType)),
    );
    return settings.copyWith(soundVoiceType: voiceType);
  }

  @override
  Future<BreathworkSettings> setVoiceLanguage(String language) async {
    final settings = await getSettings();
    await sharedPreferences.setString(
      _breathworkSoundConfigKey,
      jsonEncode(settings.copyWith(soundLanguage: language)),
    );
    return settings.copyWith(soundLanguage: language);
  }

  @override
  Future<BreathworkSettings> setVoicePrompt(String voicePrompts) async {
    final settings = await getSettings();
    await sharedPreferences.setString(
      _breathworkSoundConfigKey,
      jsonEncode(settings.copyWith(soundVoicePrompt: voicePrompts)),
    );
    return settings.copyWith(soundVoicePrompt: voicePrompts);
  }

  @override
  Future<BreathworkSettings> setVoiceSpeechRate(double speechRate) async {
    final settings = await getSettings();
    await sharedPreferences.setString(
      _breathworkSoundConfigKey,
      jsonEncode(settings.copyWith(soundSpeechRate: speechRate)),
    );
    return settings.copyWith(soundSpeechRate: speechRate);
  }

  @override
  Future<BreathworkSettings> setVoicePitch(double pitch) async {
    final settings = await getSettings();
    await sharedPreferences.setString(
      _breathworkSoundConfigKey,
      jsonEncode(settings.copyWith(soundPitch: pitch)),
    );
    return settings.copyWith(soundPitch: pitch);
  }

  @override
  Future<BreathworkSettings> setSoundEnabled(bool enabled) async {
    final settings = await getSettings();
    final updatedSettings = settings.copyWith(soundEnabled: enabled);
    await sharedPreferences.setString(
      _breathworkSoundConfigKey,
      jsonEncode(updatedSettings),
    );
    return updatedSettings;
  }

  @override
  Future<BreathworkSettings> setVibrationEnabled(bool enabled) async {
    final settings = await getSettings();
    final updatedSettings = settings.copyWith(vibrationEnabled: enabled);
    await sharedPreferences.setString(
      _breathworkSoundConfigKey,
      jsonEncode(updatedSettings),
    );
    return updatedSettings;
  }
}
