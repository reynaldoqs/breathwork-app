import 'package:ai_breathing_app/core/domain/entities/breathwork.dart';
import 'package:ai_breathing_app/features/ai_breathwork_generator/data/datasources/openai_breathwork_datasource.dart';
import 'package:ai_breathing_app/features/ai_breathwork_generator/domain/entities/breathwork_generation_request.dart';
import 'package:ai_breathing_app/features/ai_breathwork_generator/domain/repositories/ai_breathwork_repository.dart';
import 'package:fpdart/fpdart.dart';

/// Implementation of AI breathwork repository
class AiBreathworkRepositoryImpl implements AiBreathworkRepository {
  final OpenAiBreathworkDataSource dataSource;

  const AiBreathworkRepositoryImpl(this.dataSource);

  @override
  Future<Either<String, Breathwork>> generateBreathwork(
    BreathworkGenerationRequest request,
  ) async {
    try {
      final breathwork = await dataSource.generateBreathwork(request);
      return Right(breathwork);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
