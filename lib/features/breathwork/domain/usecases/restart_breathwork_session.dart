import 'package:ai_breathing_app/core/errors/failures.dart';
import 'package:fpdart/fpdart.dart';
import 'package:ai_breathing_app/features/breathwork/domain/repositories/breathwork_session_repository.dart';

class RestartBreathworkSessionUseCase {
  final BreathworkSessionRepository repository;

  RestartBreathworkSessionUseCase(this.repository);

  Future<Either<Failure, void>> call() {
    return repository.restartSession();
  }
}
