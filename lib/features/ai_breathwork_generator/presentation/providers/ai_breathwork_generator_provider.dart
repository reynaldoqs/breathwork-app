import 'package:ai_breathing_app/core/domain/entities/breathwork.dart';
import 'package:ai_breathing_app/features/ai_breathwork_generator/data/datasources/openai_breathwork_datasource.dart';
import 'package:ai_breathing_app/features/ai_breathwork_generator/data/repositories/ai_breathwork_repository_impl.dart';
import 'package:ai_breathing_app/features/ai_breathwork_generator/domain/entities/breathwork_generation_request.dart';
import 'package:ai_breathing_app/features/ai_breathwork_generator/domain/repositories/ai_breathwork_repository.dart';
import 'package:ai_breathing_app/features/ai_breathwork_generator/domain/usecases/generate_breathwork.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'ai_breathwork_generator_provider.g.dart';

// Data Source Provider
@riverpod
OpenAiBreathworkDataSource openAiBreathworkDataSource(Ref ref) {
  return OpenAiBreathworkDataSourceImpl();
}

// Repository Provider
@riverpod
AiBreathworkRepository aiBreathworkRepository(Ref ref) {
  final dataSource = ref.watch(openAiBreathworkDataSourceProvider);
  return AiBreathworkRepositoryImpl(dataSource);
}

// Use Case Provider
@riverpod
GenerateBreathwork generateBreathwork(Ref ref) {
  final repository = ref.watch(aiBreathworkRepositoryProvider);
  return GenerateBreathwork(repository);
}

// State for the generator
class AiBreathworkGeneratorState {
  final bool isLoading;
  final Breathwork? generatedBreathwork;
  final String? error;

  const AiBreathworkGeneratorState({
    this.isLoading = false,
    this.generatedBreathwork,
    this.error,
  });

  AiBreathworkGeneratorState copyWith({
    bool? isLoading,
    Breathwork? generatedBreathwork,
    String? error,
  }) {
    return AiBreathworkGeneratorState(
      isLoading: isLoading ?? this.isLoading,
      generatedBreathwork: generatedBreathwork ?? this.generatedBreathwork,
      error: error ?? this.error,
    );
  }
}

// Notifier for managing generation state
@riverpod
class AiBreathworkGenerator extends _$AiBreathworkGenerator {
  @override
  AiBreathworkGeneratorState build() {
    return const AiBreathworkGeneratorState();
  }

  Future<void> generateBreathwork(BreathworkGenerationRequest request) async {
    state = state.copyWith(isLoading: true, error: null);

    final useCase = ref.read(generateBreathworkProvider);
    final result = await useCase(request);

    result.fold(
      (error) {
        state = state.copyWith(isLoading: false, error: error);
      },
      (breathwork) {
        print(breathwork);
        state = state.copyWith(
          isLoading: false,
          generatedBreathwork: breathwork,
          error: null,
        );
      },
    );
  }

  void clearError() {
    state = state.copyWith(error: null);
  }

  void reset() {
    state = const AiBreathworkGeneratorState();
  }
}
