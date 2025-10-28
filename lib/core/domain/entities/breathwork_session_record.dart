/// Domain entity for storing breathwork session records
/// This is used for persistence and history tracking, NOT for runtime session management
/// Runtime session management is handled by the breathwork feature's BreathworkSession
class BreathworkSessionRecord {
  final String id;
  final String userId;
  final List<String> breathworkIds; // IDs of breathworks completed in this session
  final DateTime startTime;
  final DateTime endTime;
  final Duration totalDuration;
  final Duration actualDuration; // Time actually spent (excluding pauses)
  final int totalBreathworks; // Number of breathworks in the session
  final int completedBreathworks; // Number actually completed
  final bool wasCompleted; // Whether the session was fully completed or stopped early
  final Map<String, dynamic>? metadata; // Additional data (e.g., heart rate, notes)

  const BreathworkSessionRecord({
    required this.id,
    required this.userId,
    required this.breathworkIds,
    required this.startTime,
    required this.endTime,
    required this.totalDuration,
    required this.actualDuration,
    required this.totalBreathworks,
    required this.completedBreathworks,
    required this.wasCompleted,
    this.metadata,
  });

  /// Calculate completion percentage
  double get completionPercentage {
    if (totalBreathworks == 0) return 0.0;
    return (completedBreathworks / totalBreathworks * 100).clamp(0.0, 100.0);
  }

  /// Check if session was partially completed
  bool get isPartiallyCompleted {
    return completedBreathworks > 0 && completedBreathworks < totalBreathworks;
  }

  /// Get session duration in minutes
  int get durationInMinutes {
    return actualDuration.inMinutes;
  }

  BreathworkSessionRecord copyWith({
    String? id,
    String? userId,
    List<String>? breathworkIds,
    DateTime? startTime,
    DateTime? endTime,
    Duration? totalDuration,
    Duration? actualDuration,
    int? totalBreathworks,
    int? completedBreathworks,
    bool? wasCompleted,
    Map<String, dynamic>? metadata,
  }) {
    return BreathworkSessionRecord(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      breathworkIds: breathworkIds ?? this.breathworkIds,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      totalDuration: totalDuration ?? this.totalDuration,
      actualDuration: actualDuration ?? this.actualDuration,
      totalBreathworks: totalBreathworks ?? this.totalBreathworks,
      completedBreathworks: completedBreathworks ?? this.completedBreathworks,
      wasCompleted: wasCompleted ?? this.wasCompleted,
      metadata: metadata ?? this.metadata,
    );
  }
}
