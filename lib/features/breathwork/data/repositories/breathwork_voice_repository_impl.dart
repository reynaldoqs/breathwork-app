import 'package:ai_breathing_app/features/breathwork/data/datasources/flutter_tts_service.dart';
import 'package:ai_breathing_app/features/breathwork/domain/repositories/breathwork_voice_repository.dart';

class BreathworkVoiceRepositoryImpl implements BreathworkVoiceRepository {
  final FlutterTtsService flutterTtsService;

  BreathworkVoiceRepositoryImpl({required this.flutterTtsService});

  @override
  Future<void> speak(String text) async {
    return flutterTtsService.speak(text);
  }

  @override
  Future<void> stop() async {
    return flutterTtsService.stop();
  }
}
