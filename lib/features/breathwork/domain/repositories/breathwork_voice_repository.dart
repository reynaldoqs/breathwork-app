abstract class BreathworkVoiceRepository {
  Future<void> speak(String text);
  Future<void> stop();
}
