import 'package:ai_breathing_app/core/domain/entities/breathwork.dart';
import 'package:ai_breathing_app/features/ai_breathwork_generator/domain/entities/breathwork_generation_request.dart';
import 'package:fpdart/fpdart.dart';

/// Repository interface for AI breathwork generation
abstract class AiBreathworkRepository {
  /// Generate a breathwork exercise using AI based on the request
  Future<Either<String, Breathwork>> generateBreathwork(
    BreathworkGenerationRequest request,
  );
}
