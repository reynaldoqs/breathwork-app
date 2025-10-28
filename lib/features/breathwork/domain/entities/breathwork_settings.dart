class BreathworkSettings {
  final bool soundEnabled;
  final double soundVolume;
  final String soundLanguage;
  final VoiceType soundVoiceType;
  // INFO: voice prompt is a string of breathwork phases separated by # inhale#hold#exhale
  final String soundVoicePrompt;
  final double soundSpeechRate;
  final double soundPitch;
  final bool vibrationEnabled;

  const BreathworkSettings({
    required this.soundVolume,
    required this.soundEnabled,
    required this.soundLanguage,
    required this.soundVoiceType,
    required this.soundVoicePrompt,
    required this.soundSpeechRate,
    required this.soundPitch,
    required this.vibrationEnabled,
  });

  List<String> get soundVoicePromptList => soundVoicePrompt.split('#');

  String phasePrompt(String phase) {
    final phases = soundVoicePromptList;
    if (phases.length < 3) return phase;

    switch (phase) {
      case 'inhale':
        return phases[0];
      case 'hold':
        return phases[1];
      case 'exhale':
        return phases[2];
      default:
        return '';
    }
  }
}

enum VoiceType { male, female }
