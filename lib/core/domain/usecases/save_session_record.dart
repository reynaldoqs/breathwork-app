import 'package:ai_breathing_app/core/domain/entities/breathwork_session_record.dart';
import 'package:ai_breathing_app/core/domain/repositories/breathwork_session_record_repository.dart';
import 'package:dartz/dartz.dart';

class SaveSessionRecord {
  final BreathworkSessionRecordRepository repository;

  SaveSessionRecord(this.repository);

  Future<Either<String, BreathworkSessionRecord>> call(
    BreathworkSessionRecord record,
  ) async {
    return await repository.saveSessionRecord(record);
  }
}
