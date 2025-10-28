import 'package:ai_breathing_app/core/domain/entities/breathwork_session_record.dart';

class BreathworkSessionRecordModel extends BreathworkSessionRecord {
  const BreathworkSessionRecordModel({
    required super.id,
    required super.userId,
    required super.breathworkIds,
    required super.startTime,
    required super.endTime,
    required super.totalDuration,
    required super.actualDuration,
    required super.totalBreathworks,
    required super.completedBreathworks,
    required super.wasCompleted,
    super.metadata,
  });

  /// Convert from JSON (Supabase)
  factory BreathworkSessionRecordModel.fromJson(Map<String, dynamic> json) {
    return BreathworkSessionRecordModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      breathworkIds: List<String>.from(json['breathwork_ids'] as List),
      startTime: DateTime.parse(json['start_time'] as String),
      endTime: DateTime.parse(json['end_time'] as String),
      totalDuration: Duration(milliseconds: json['total_duration_ms'] as int),
      actualDuration: Duration(milliseconds: json['actual_duration_ms'] as int),
      totalBreathworks: json['total_breathworks'] as int,
      completedBreathworks: json['completed_breathworks'] as int,
      wasCompleted: json['was_completed'] as bool,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );
  }

  /// Convert to JSON (Supabase)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'breathwork_ids': breathworkIds,
      'start_time': startTime.toIso8601String(),
      'end_time': endTime.toIso8601String(),
      'total_duration_ms': totalDuration.inMilliseconds,
      'actual_duration_ms': actualDuration.inMilliseconds,
      'total_breathworks': totalBreathworks,
      'completed_breathworks': completedBreathworks,
      'was_completed': wasCompleted,
      'metadata': metadata,
    };
  }

  /// Convert from domain entity
  factory BreathworkSessionRecordModel.fromEntity(
    BreathworkSessionRecord entity,
  ) {
    return BreathworkSessionRecordModel(
      id: entity.id,
      userId: entity.userId,
      breathworkIds: entity.breathworkIds,
      startTime: entity.startTime,
      endTime: entity.endTime,
      totalDuration: entity.totalDuration,
      actualDuration: entity.actualDuration,
      totalBreathworks: entity.totalBreathworks,
      completedBreathworks: entity.completedBreathworks,
      wasCompleted: entity.wasCompleted,
      metadata: entity.metadata,
    );
  }
}
