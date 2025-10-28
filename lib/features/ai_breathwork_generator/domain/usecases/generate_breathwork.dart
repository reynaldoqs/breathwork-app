import 'package:ai_breathing_app/core/domain/entities/breathwork.dart';
import 'package:ai_breathing_app/features/ai_breathwork_generator/domain/entities/breathwork_generation_request.dart';
import 'package:ai_breathing_app/features/ai_breathwork_generator/domain/repositories/ai_breathwork_repository.dart';
import 'package:fpdart/fpdart.dart';

/// Use case for generating breathwork exercises using AI
class GenerateBreathwork {
  final AiBreathworkRepository repository;

  const GenerateBreathwork(this.repository);

  Future<Either<String, Breathwork>> call(
    BreathworkGenerationRequest request,
  ) async {
    return await repository.generateBreathwork(request);
  }
}
