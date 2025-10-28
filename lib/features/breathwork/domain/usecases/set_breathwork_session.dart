import 'package:ai_breathing_app/core/domain/entities/breathwork.dart';
import 'package:fpdart/fpdart.dart';
import 'package:ai_breathing_app/core/errors/failures.dart';
import 'package:ai_breathing_app/features/breathwork/domain/repositories/breathwork_session_repository.dart';

class SetBreathworkSession {
  final BreathworkSessionRepository repository;

  SetBreathworkSession(this.repository);

  Future<Either<Failure, void>> call(List<Breathwork> breathworks) async {
    return await repository.setSession(breathworks);
  }
}
