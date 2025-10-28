import 'package:ai_breathing_app/features/breathwork/domain/entities/breathwork_settings.dart';

class BreathworkSettingsModel extends BreathworkSettings {
  const BreathworkSettingsModel({
    required super.soundVolume,
    required super.soundEnabled,
    required super.soundLanguage,
    required super.soundVoiceType,
    required super.soundVoicePrompt,
    required super.soundSpeechRate,
    required super.soundPitch,
    required super.vibrationEnabled,
  });

  factory BreathworkSettingsModel.fromJson(Map<String, dynamic> json) {
    return BreathworkSettingsModel(
      soundVolume: json['soundVolume'] as double,
      soundEnabled: json['soundEnabled'] as bool,
      soundLanguage: json['soundLanguage'] as String,
      soundVoiceType: VoiceType.values[json['soundVoiceType'] as int],
      soundVoicePrompt: json['soundVoicePrompt'] as String,
      soundSpeechRate: json['soundSpeechRate'] as double,
      soundPitch: json['soundPitch'] as double,
      vibrationEnabled: json['vibrationEnabled'] as bool,
    );
  }

  BreathworkSettings copyWith({
    double? soundVolume,
    bool? soundEnabled,
    String? soundLanguage,
    VoiceType? soundVoiceType,
    String? soundVoicePrompt,
    double? soundSpeechRate,
    double? soundPitch,
    bool? vibrationEnabled,
  }) {
    return BreathworkSettingsModel(
      soundVolume: soundVolume ?? this.soundVolume,
      soundEnabled: soundEnabled ?? this.soundEnabled,
      soundLanguage: soundLanguage ?? this.soundLanguage,
      soundVoiceType: soundVoiceType ?? this.soundVoiceType,
      soundVoicePrompt: soundVoicePrompt ?? this.soundVoicePrompt,
      soundSpeechRate: soundSpeechRate ?? this.soundSpeechRate,
      soundPitch: soundPitch ?? this.soundPitch,
      vibrationEnabled: vibrationEnabled ?? this.vibrationEnabled,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'soundVolume': soundVolume,
      'soundEnabled': soundEnabled,
      'soundLanguage': soundLanguage,
      'soundVoiceType': soundVoiceType.index,
      'soundVoicePrompt': soundVoicePrompt,
      'soundSpeechRate': soundSpeechRate,
      'soundPitch': soundPitch,
      'vibrationEnabled': vibrationEnabled,
    };
  }
}
