import 'package:ai_breathing_app/features/breathwork/domain/repositories/breathwork_voice_repository.dart';

class SpeakBreathworkPhase {
  final BreathworkVoiceRepository repository;

  SpeakBreathworkPhase(this.repository);

  Future<void> call(String text) async {
    return repository.speak(text);
  }
}
