import 'package:fpdart/fpdart.dart';
import 'package:ai_breathing_app/core/errors/failures.dart';
import 'package:ai_breathing_app/features/breathwork/domain/repositories/breathwork_session_repository.dart';

class StopBreathworkSession {
  final BreathworkSessionRepository repository;

  StopBreathworkSession(this.repository);

  Future<Either<Failure, void>> call() async {
    return await repository.stopSession();
  }
}
