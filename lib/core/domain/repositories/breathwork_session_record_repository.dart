import 'package:ai_breathing_app/core/domain/entities/breathwork_session_record.dart';
import 'package:dartz/dartz.dart';

/// Repository interface for breathwork session records
/// Defines the contract for data operations
abstract class BreathworkSessionRecordRepository {
  /// Save a new session record
  Future<Either<String, BreathworkSessionRecord>> saveSessionRecord(
    BreathworkSessionRecord record,
  );

  /// Get session record by ID
  Future<Either<String, BreathworkSessionRecord>> getSessionRecord(String id);

  /// Get all session records for a user
  Future<Either<String, List<BreathworkSessionRecord>>> getUserSessionRecords(
    String userId, {
    int? limit,
    DateTime? startDate,
    DateTime? endDate,
  });

  /// Get session statistics for a user
  Future<Either<String, SessionStatistics>> getUserStatistics(String userId);

  /// Delete a session record
  Future<Either<String, void>> deleteSessionRecord(String id);
}

/// Statistics entity for user's breathwork sessions
class SessionStatistics {
  final int totalSessions;
  final int completedSessions;
  final Duration totalDuration;
  final double averageCompletionRate;
  final int currentStreak; // Days in a row with at least one session
  final int longestStreak;

  const SessionStatistics({
    required this.totalSessions,
    required this.completedSessions,
    required this.totalDuration,
    required this.averageCompletionRate,
    required this.currentStreak,
    required this.longestStreak,
  });
}
