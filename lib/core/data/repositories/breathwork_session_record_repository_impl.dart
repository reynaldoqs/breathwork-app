import 'package:ai_breathing_app/core/data/datasources/breathwork_session_record_remote_datasource.dart';
import 'package:ai_breathing_app/core/data/models/breathwork_session_record_model.dart';
import 'package:ai_breathing_app/core/domain/entities/breathwork_session_record.dart';
import 'package:ai_breathing_app/core/domain/repositories/breathwork_session_record_repository.dart';
import 'package:dartz/dartz.dart';

class BreathworkSessionRecordRepositoryImpl
    implements BreathworkSessionRecordRepository {
  final BreathworkSessionRecordRemoteDataSource remoteDataSource;

  BreathworkSessionRecordRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<String, BreathworkSessionRecord>> saveSessionRecord(
    BreathworkSessionRecord record,
  ) async {
    try {
      final model = BreathworkSessionRecordModel.fromEntity(record);
      final result = await remoteDataSource.saveSessionRecord(model);
      return Right(result);
    } catch (e) {
      return Left('Failed to save session record: ${e.toString()}');
    }
  }

  @override
  Future<Either<String, BreathworkSessionRecord>> getSessionRecord(
    String id,
  ) async {
    try {
      final result = await remoteDataSource.getSessionRecord(id);
      return Right(result);
    } catch (e) {
      return Left('Failed to get session record: ${e.toString()}');
    }
  }

  @override
  Future<Either<String, List<BreathworkSessionRecord>>> getUserSessionRecords(
    String userId, {
    int? limit,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      final result = await remoteDataSource.getUserSessionRecords(
        userId,
        limit: limit,
        startDate: startDate,
        endDate: endDate,
      );
      return Right(result);
    } catch (e) {
      return Left('Failed to get user session records: ${e.toString()}');
    }
  }

  @override
  Future<Either<String, SessionStatistics>> getUserStatistics(
    String userId,
  ) async {
    try {
      final result = await remoteDataSource.getUserStatistics(userId);
      return Right(result);
    } catch (e) {
      return Left('Failed to get user statistics: ${e.toString()}');
    }
  }

  @override
  Future<Either<String, void>> deleteSessionRecord(String id) async {
    try {
      await remoteDataSource.deleteSessionRecord(id);
      return const Right(null);
    } catch (e) {
      return Left('Failed to delete session record: ${e.toString()}');
    }
  }
}
