import 'package:ai_breathing_app/features/breathwork/data/datasources/flutter_tts_service.dart';
import 'package:ai_breathing_app/features/breathwork/data/repositories/breathwork_voice_repository_impl.dart';
import 'package:ai_breathing_app/features/breathwork/domain/repositories/breathwork_voice_repository.dart';
import 'package:ai_breathing_app/features/breathwork/domain/usecases/speak_breathwork_phase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'breathwork_voice_provider.g.dart';

@riverpod
FlutterTtsServiceImpl flutterTtsService(Ref ref) {
  return FlutterTtsServiceImpl();
}

@riverpod
BreathworkVoiceRepository breathworkVoiceRepository(Ref ref) {
  final flutterTtsService = ref.read(flutterTtsServiceProvider);
  return BreathworkVoiceRepositoryImpl(flutterTtsService: flutterTtsService);
}

@riverpod
SpeakBreathworkPhase speakBreathworkPhase(Ref ref) {
  final voiceRepository = ref.watch(breathworkVoiceRepositoryProvider);
  return SpeakBreathworkPhase(voiceRepository);
}

class BreathWorkVoiceState {
  final bool isLoading;
  final bool hasError;

  BreathWorkVoiceState({required this.isLoading, required this.hasError});
}

@riverpod
class BreathworkVoiceNotifier extends _$BreathworkVoiceNotifier {
  @override
  BreathWorkVoiceState build() {
    return BreathWorkVoiceState(isLoading: false, hasError: false);
  }

  Future<void> speak(String text) async {
    // Check if provider is still mounted before accessing ref
    print("mounted: ${ref.mounted}");
    if (!ref.mounted) return;
    print("mounted: es baby");

    // Read the use case before any async operations
    final speakUseCase = ref.read(speakBreathworkPhaseProvider);

    // Perform async operation
    await speakUseCase(text);

    // Check if provider is still mounted after async gap
    if (!ref.mounted) return;
  }
}
