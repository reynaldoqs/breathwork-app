import 'package:ai_breathing_app/core/data/datasources/breathwork_session_record_remote_datasource.dart';
import 'package:ai_breathing_app/core/data/repositories/breathwork_session_record_repository_impl.dart';
import 'package:ai_breathing_app/core/domain/repositories/breathwork_session_record_repository.dart';
import 'package:ai_breathing_app/core/domain/usecases/get_user_session_records.dart';
import 'package:ai_breathing_app/core/domain/usecases/get_user_statistics.dart';
import 'package:ai_breathing_app/core/domain/usecases/save_session_record.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// Data Source Provider
final breathworkSessionRecordDataSourceProvider =
    Provider<BreathworkSessionRecordRemoteDataSource>((ref) {
  return SupabaseBreathworkSessionRecordDataSource(Supabase.instance.client);
});

// Repository Provider
final breathworkSessionRecordRepositoryProvider =
    Provider<BreathworkSessionRecordRepository>((ref) {
  return BreathworkSessionRecordRepositoryImpl(
    ref.watch(breathworkSessionRecordDataSourceProvider),
  );
});

// Use Case Providers
final saveSessionRecordProvider = Provider<SaveSessionRecord>((ref) {
  return SaveSessionRecord(
    ref.watch(breathworkSessionRecordRepositoryProvider),
  );
});

final getUserSessionRecordsProvider = Provider<GetUserSessionRecords>((ref) {
  return GetUserSessionRecords(
    ref.watch(breathworkSessionRecordRepositoryProvider),
  );
});

final getUserStatisticsProvider = Provider<GetUserStatistics>((ref) {
  return GetUserStatistics(
    ref.watch(breathworkSessionRecordRepositoryProvider),
  );
});
