import 'package:ai_breathing_app/core/domain/entities/breathwork_session_record.dart';
import 'package:ai_breathing_app/core/domain/repositories/breathwork_session_record_repository.dart';
import 'package:dartz/dartz.dart';

class GetUserSessionRecords {
  final BreathworkSessionRecordRepository repository;

  GetUserSessionRecords(this.repository);

  Future<Either<String, List<BreathworkSessionRecord>>> call(
    String userId, {
    int? limit,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    return await repository.getUserSessionRecords(
      userId,
      limit: limit,
      startDate: startDate,
      endDate: endDate,
    );
  }
}
