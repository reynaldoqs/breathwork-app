import 'package:ai_breathing_app/core/data/models/breathwork_session_record_model.dart';
import 'package:ai_breathing_app/core/domain/repositories/breathwork_session_record_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class BreathworkSessionRecordRemoteDataSource {
  Future<BreathworkSessionRecordModel> saveSessionRecord(
    BreathworkSessionRecordModel record,
  );
  Future<BreathworkSessionRecordModel> getSessionRecord(String id);
  Future<List<BreathworkSessionRecordModel>> getUserSessionRecords(
    String userId, {
    int? limit,
    DateTime? startDate,
    DateTime? endDate,
  });
  Future<SessionStatistics> getUserStatistics(String userId);
  Future<void> deleteSessionRecord(String id);
}

class SupabaseBreathworkSessionRecordDataSource
    implements BreathworkSessionRecordRemoteDataSource {
  final SupabaseClient supabase;

  SupabaseBreathworkSessionRecordDataSource(this.supabase);

  @override
  Future<BreathworkSessionRecordModel> saveSessionRecord(
    BreathworkSessionRecordModel record,
  ) async {
    try {
      final response = await supabase
          .from('breathwork_session_records')
          .insert(record.toJson())
          .select()
          .single();

      return BreathworkSessionRecordModel.fromJson(response);
    } catch (e) {
      throw Exception('Failed to save session record: $e');
    }
  }

  @override
  Future<BreathworkSessionRecordModel> getSessionRecord(String id) async {
    try {
      final response = await supabase
          .from('breathwork_session_records')
          .select()
          .eq('id', id)
          .single();

      return BreathworkSessionRecordModel.fromJson(response);
    } catch (e) {
      throw Exception('Failed to get session record: $e');
    }
  }

  @override
  Future<List<BreathworkSessionRecordModel>> getUserSessionRecords(
    String userId, {
    int? limit,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      var query = supabase
          .from('breathwork_session_records')
          .select()
          .eq('user_id', userId)
          .order('start_time', ascending: false);

      if (startDate != null) {
        query = query.gte('start_time', startDate.toIso8601String());
      }
      if (endDate != null) {
        query = query.lte('start_time', endDate.toIso8601String());
      }
      if (limit != null) {
        query = query.limit(limit);
      }

      final response = await query;

      return (response as List)
          .map((json) => BreathworkSessionRecordModel.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception('Failed to get user session records: $e');
    }
  }

  @override
  Future<SessionStatistics> getUserStatistics(String userId) async {
    try {
      // This would typically use a database function or aggregation
      // For now, we'll fetch records and calculate client-side
      final records = await getUserSessionRecords(userId);

      final totalSessions = records.length;
      final completedSessions = records.where((r) => r.wasCompleted).length;
      final totalDuration = records.fold<Duration>(
        Duration.zero,
        (sum, record) => sum + record.actualDuration,
      );
      final averageCompletionRate = totalSessions > 0
          ? records.fold<double>(
                0.0,
                (sum, record) => sum + record.completionPercentage,
              ) /
              totalSessions
          : 0.0;

      // Calculate streaks (simplified - you might want to use a DB function)
      final currentStreak = _calculateCurrentStreak(records);
      final longestStreak = _calculateLongestStreak(records);

      return SessionStatistics(
        totalSessions: totalSessions,
        completedSessions: completedSessions,
        totalDuration: totalDuration,
        averageCompletionRate: averageCompletionRate,
        currentStreak: currentStreak,
        longestStreak: longestStreak,
      );
    } catch (e) {
      throw Exception('Failed to get user statistics: $e');
    }
  }

  @override
  Future<void> deleteSessionRecord(String id) async {
    try {
      await supabase.from('breathwork_session_records').delete().eq('id', id);
    } catch (e) {
      throw Exception('Failed to delete session record: $e');
    }
  }

  int _calculateCurrentStreak(List<BreathworkSessionRecordModel> records) {
    if (records.isEmpty) return 0;

    final sortedRecords = records.toList()
      ..sort((a, b) => b.startTime.compareTo(a.startTime));

    final today = DateTime.now();
    var streak = 0;
    var currentDate = DateTime(today.year, today.month, today.day);

    for (final record in sortedRecords) {
      final recordDate = DateTime(
        record.startTime.year,
        record.startTime.month,
        record.startTime.day,
      );

      if (recordDate == currentDate ||
          recordDate == currentDate.subtract(const Duration(days: 1))) {
        streak++;
        currentDate = recordDate.subtract(const Duration(days: 1));
      } else {
        break;
      }
    }

    return streak;
  }

  int _calculateLongestStreak(List<BreathworkSessionRecordModel> records) {
    if (records.isEmpty) return 0;

    final sortedRecords = records.toList()
      ..sort((a, b) => a.startTime.compareTo(b.startTime));

    var longestStreak = 1;
    var currentStreak = 1;
    DateTime? previousDate;

    for (final record in sortedRecords) {
      final recordDate = DateTime(
        record.startTime.year,
        record.startTime.month,
        record.startTime.day,
      );

      if (previousDate != null) {
        final daysDiff = recordDate.difference(previousDate).inDays;
        if (daysDiff == 1) {
          currentStreak++;
          longestStreak =
              currentStreak > longestStreak ? currentStreak : longestStreak;
        } else if (daysDiff > 1) {
          currentStreak = 1;
        }
      }

      previousDate = recordDate;
    }

    return longestStreak;
  }
}
