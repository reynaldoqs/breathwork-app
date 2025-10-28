import 'package:ai_breathing_app/core/domain/repositories/breathwork_session_record_repository.dart';
import 'package:dartz/dartz.dart';

class GetUserStatistics {
  final BreathworkSessionRecordRepository repository;

  GetUserStatistics(this.repository);

  Future<Either<String, SessionStatistics>> call(String userId) async {
    return await repository.getUserStatistics(userId);
  }
}
