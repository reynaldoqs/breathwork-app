import 'package:fpdart/fpdart.dart';
import 'package:ai_breathing_app/core/domain/entities/breathwork.dart';
import 'package:ai_breathing_app/core/errors/failures.dart';
import 'package:ai_breathing_app/features/breathwork/domain/entities/breathwork_session.dart';

abstract class BreathworkSessionRepository {
  Future<Either<Failure, void>> setSession(List<Breathwork> breathwork);
  Future<Either<Failure, void>> startSession();
  Future<Either<Failure, void>> pauseSession();
  Future<Either<Failure, void>> resumeSession();
  Future<Either<Failure, void>> stopSession();
  Future<Either<Failure, void>> restartSession();
  Stream<BreathworkSession?> get sessionStream;
  BreathworkSession? get currentSession;
}
