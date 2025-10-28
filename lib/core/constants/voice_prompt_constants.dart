class VoicePromptConstants {
  static const String inhaleHoldExhale = 'Inhale#Hold#Exhale';
  static const String inHoldOut = 'In#Hold#Out';
  static const String breathInHoldBreathOut = 'Breath In#Hold#Breath Out';

  static const String defaultPrompt = inhaleHoldExhale;

  static const List<String> availablePrompts = [
    inhaleHoldExhale,
    inHoldOut,
    breathInHoldBreathOut,
  ];
}
