import 'package:ai_breathing_app/core/domain/entities/breathwork.dart';

enum BreathworkSessionStatus { idle, running, paused, completed }

class BreathworkSession {
  final String id;
  final List<Breathwork> breathworks;
  final int currentBreathworkIndex;
  final BreathworkSessionStatus status;
  final int currentPhaseIndex;
  final Duration elapsedTime;
  final DateTime? startTime;
  final DateTime? pauseTime;
  final Duration pausedDuration;

  const BreathworkSession({
    required this.id,
    required this.breathworks,
    required this.currentBreathworkIndex,
    required this.status,
    required this.currentPhaseIndex,
    required this.elapsedTime,
    this.startTime,
    this.pauseTime,
    this.pausedDuration = Duration.zero,
  });

  // Factory constructor to create initial session from Breathwork
  factory BreathworkSession.fromBreathworks(List<Breathwork> breathworks) {
    return BreathworkSession(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      breathworks: breathworks,
      currentBreathworkIndex: 0,
      status: BreathworkSessionStatus.idle,
      currentPhaseIndex: 0,
      elapsedTime: Duration.zero,
    );
  }

  BreathworkSession copyWith({
    String? id,
    List<Breathwork>? breathworks,
    BreathworkSessionStatus? status,
    int? currentPhaseIndex,
    int? currentBreathworkIndex,
    Duration? elapsedTime,
    DateTime? startTime,
    DateTime? pauseTime,
    Duration? pausedDuration,
  }) {
    return BreathworkSession(
      id: id ?? this.id,
      breathworks: breathworks ?? this.breathworks,
      currentBreathworkIndex:
          currentBreathworkIndex ?? this.currentBreathworkIndex,
      status: status ?? this.status,
      currentPhaseIndex: currentPhaseIndex ?? this.currentPhaseIndex,
      elapsedTime: elapsedTime ?? this.elapsedTime,
      startTime: startTime ?? this.startTime,
      pauseTime: pauseTime ?? this.pauseTime,
      pausedDuration: pausedDuration ?? this.pausedDuration,
    );
  }

  // Calculated properties based on Breathwork entity
  Duration get totalDuration {
    return breathworks.fold(
      Duration.zero,
      (sum, breathwork) => sum + breathwork.totalDuration,
    );
  }

  BreathworkPhase get currentPhase {
    if (currentPhaseIndex >= 0 &&
        currentPhaseIndex < currentBreathwork.phases.length) {
      return currentBreathwork.phases[currentPhaseIndex].phase;
    }
    return status == BreathworkSessionStatus.completed
        ? BreathworkPhase.completed
        : BreathworkPhase.ready;
  }

  Breathwork get currentBreathwork {
    return breathworks[currentBreathworkIndex];
  }

  double get progress {
    if (totalDuration.inMilliseconds == 0) return 0.0;
    return (elapsedTime.inMilliseconds / totalDuration.inMilliseconds).clamp(
      0.0,
      1.0,
    );
  }

  Duration get remainingTime {
    return totalDuration - elapsedTime;
  }

  Duration get currentPhaseDuration {
    return Duration(
      seconds: currentBreathwork.phases[currentPhaseIndex].duration,
    );
  }

  Duration get currentPhaseElapsed {
    Duration phaseStartTime = Duration.zero;
    for (int i = 0; i < currentPhaseIndex; i++) {
      phaseStartTime += Duration(seconds: currentBreathwork.phases[i].duration);
    }
    return elapsedTime - phaseStartTime;
  }

  double get currentPhaseProgress {
    final phaseDuration = currentPhaseDuration;
    if (phaseDuration.inMilliseconds == 0) return 0.0;
    return (currentPhaseElapsed.inMilliseconds / phaseDuration.inMilliseconds)
        .clamp(0.0, 1.0);
  }

  // Status getters
  bool get isOngoing => status == BreathworkSessionStatus.running;
  bool get isPaused => status == BreathworkSessionStatus.paused;
  bool get isCompleted => status == BreathworkSessionStatus.completed;
  bool get isIdle => status == BreathworkSessionStatus.idle;
  bool get isActive => isOngoing || isPaused;
}
