import 'dart:async';
import 'package:fpdart/fpdart.dart';
import 'package:ai_breathing_app/core/domain/entities/breathwork.dart';
import 'package:ai_breathing_app/core/errors/failures.dart';
import 'package:ai_breathing_app/features/breathwork/domain/entities/breathwork_session.dart';
import 'package:ai_breathing_app/features/breathwork/domain/repositories/breathwork_session_repository.dart';

class BreathworkSessionRepositoryImpl implements BreathworkSessionRepository {
  // Stream controller for session updates
  late final StreamController<BreathworkSession?> _sessionController;

  // Session state
  BreathworkSession? _currentSession;

  // Timer management
  Timer? _sessionTimer;
  DateTime? _sessionStartTime;
  DateTime? _pauseStartTime;
  Duration _totalPausedDuration = Duration.zero;

  BreathworkSessionRepositoryImpl() {
    // Create broadcast stream that delivers current state to new listeners
    _sessionController = StreamController<BreathworkSession?>.broadcast(
      onListen: () {
        // Immediately deliver current state to new subscriber
        // This ensures the controller always gets the latest state
        if (!_sessionController.isClosed) {
          _sessionController.add(_currentSession);
          print(
            "Repository: Delivered current state to new listener: $_currentSession",
          );
        }
      },
    );
    print("Repository initialized with session: $_currentSession");
  }

  @override
  Stream<BreathworkSession?> get sessionStream => _sessionController.stream;

  @override
  BreathworkSession? get currentSession => _currentSession;

  // =============================================================================
  // PUBLIC METHODS
  // =============================================================================

  @override
  Future<Either<Failure, void>> setSession(List<Breathwork> breathworks) async {
    try {
      // Stop any existing session first
      await _cleanupCurrentSession();

      // Create new session
      _currentSession = BreathworkSession.fromBreathworks(breathworks);

      _emitSessionUpdate();

      return right(null);
    } catch (e) {
      return left(
        ServerFailure(message: 'Failed to set breathwork session: $e'),
      );
    }
  }

  @override
  Future<Either<Failure, void>> startSession() async {
    try {
      if (_currentSession == null) {
        return left(ServerFailure(message: 'No breathwork session set'));
      }

      if (_currentSession!.isOngoing) {
        return left(ServerFailure(message: 'Session is already running'));
      }

      // Initialize session for start
      _currentSession = _currentSession!.copyWith(
        status: BreathworkSessionStatus.running,
        startTime: DateTime.now(),
        currentPhaseIndex: 0,
        elapsedTime: Duration.zero,
      );

      // Reset timing variables
      _sessionStartTime = DateTime.now();
      _totalPausedDuration = Duration.zero;
      _pauseStartTime = null;

      // Start the timer
      _startTimer();
      _emitSessionUpdate();

      return right(null);
    } catch (e) {
      return left(ServerFailure(message: 'Failed to start session: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> pauseSession() async {
    try {
      if (_currentSession == null || !_currentSession!.isOngoing) {
        return left(ServerFailure(message: 'No active session to pause'));
      }

      // Stop timer and record pause time
      _sessionTimer?.cancel();
      _pauseStartTime = DateTime.now();

      _currentSession = _currentSession!.copyWith(
        status: BreathworkSessionStatus.paused,
        pauseTime: DateTime.now(),
      );

      _emitSessionUpdate();
      return right(null);
    } catch (e) {
      return left(ServerFailure(message: 'Failed to pause session: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> resumeSession() async {
    try {
      if (_currentSession == null || !_currentSession!.isPaused) {
        return left(ServerFailure(message: 'No paused session to resume'));
      }

      // Calculate total paused duration
      if (_pauseStartTime != null) {
        _totalPausedDuration += DateTime.now().difference(_pauseStartTime!);
        _pauseStartTime = null;
      }

      _currentSession = _currentSession!.copyWith(
        status: BreathworkSessionStatus.running,
      );

      _startTimer();
      _emitSessionUpdate();
      return right(null);
    } catch (e) {
      return left(ServerFailure(message: 'Failed to resume session: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> stopSession() async {
    try {
      await _cleanupCurrentSession();
      return right(null);
    } catch (e) {
      return left(ServerFailure(message: 'Failed to stop session: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> restartSession() async {
    print("Restarting session");
    try {
      await _cleanupCurrentSession();
      _currentSession = _currentSession!.copyWith(
        status: BreathworkSessionStatus.idle,
      );
      _emitSessionUpdate();
      return right(null);
    } catch (e) {
      return left(ServerFailure(message: 'Failed to restart session: $e'));
    }
  }

  // =============================================================================
  // PRIVATE METHODS
  // =============================================================================

  void _startTimer() {
    _sessionTimer?.cancel();
    _sessionTimer = Timer.periodic(const Duration(milliseconds: 500), (timer) {
      _updateSessionProgress();
    });
  }

  void _updateSessionProgress() {
    if (_currentSession == null ||
        _sessionStartTime == null ||
        !_currentSession!.isOngoing) {
      _sessionTimer?.cancel();
      return;
    }

    final now = DateTime.now();
    final totalElapsed =
        now.difference(_sessionStartTime!) - _totalPausedDuration;

    // Calculate session progress across all breathworks
    final sessionInfo = _calculateSessionProgress(totalElapsed);

    // Check if entire session completed
    if (sessionInfo.isCompleted) {
      _completeSession();
      return;
    }

    // Check if breathwork changed
    final breathworkChanged =
        sessionInfo.breathworkIndex != _currentSession!.currentBreathworkIndex;

    if (breathworkChanged) {
      print(
        'Repository: Transitioning to breathwork ${sessionInfo.breathworkIndex + 1}/${_currentSession!.breathworks.length}',
      );
    }

    // Update session with new progress
    _currentSession = _currentSession!.copyWith(
      currentBreathworkIndex: sessionInfo.breathworkIndex,
      currentPhaseIndex: sessionInfo.phaseIndex,
      elapsedTime: totalElapsed,
    );

    _emitSessionUpdate();
  }

  /// Calculate which breathwork and phase we're in based on total elapsed time
  SessionProgressInfo _calculateSessionProgress(Duration totalElapsed) {
    if (_currentSession == null) {
      return SessionProgressInfo(
        breathworkIndex: 0,
        phaseIndex: 0,
        isCompleted: true,
      );
    }

    Duration accumulatedTime = Duration.zero;

    // Iterate through all breathworks
    for (
      int breathworkIdx = 0;
      breathworkIdx < _currentSession!.breathworks.length;
      breathworkIdx++
    ) {
      final breathwork = _currentSession!.breathworks[breathworkIdx];
      final breathworkDuration = breathwork.totalDuration;
      final breathworkEndTime = accumulatedTime + breathworkDuration;

      // Check if we're still in this breathwork
      if (totalElapsed < breathworkEndTime) {
        // Calculate elapsed time within this breathwork
        final elapsedInBreathwork = totalElapsed - accumulatedTime;

        // Find the current phase within this breathwork
        final phaseInfo = _calculateCurrentPhaseInBreathwork(
          breathwork,
          elapsedInBreathwork,
        );

        return SessionProgressInfo(
          breathworkIndex: breathworkIdx,
          phaseIndex: phaseInfo.phaseIndex,
          isCompleted: false,
        );
      }

      accumulatedTime = breathworkEndTime;
    }

    // All breathworks completed
    return SessionProgressInfo(
      breathworkIndex: _currentSession!.breathworks.length - 1,
      phaseIndex: _currentSession!.breathworks.last.phases.length - 1,
      isCompleted: true,
    );
  }

  /// Calculate current phase within a specific breathwork
  PhaseInfo _calculateCurrentPhaseInBreathwork(
    Breathwork breathwork,
    Duration elapsed,
  ) {
    // Calculate duration of one complete cycle (all phases once)
    final cycleDuration = breathwork.phases.fold(
      Duration.zero,
      (sum, phase) => sum + Duration(seconds: phase.duration),
    );

    // Calculate which repetition we're in (0-indexed)
    final currentRepetition =
        elapsed.inMilliseconds ~/ cycleDuration.inMilliseconds;

    // Check if all repetitions are completed
    if (currentRepetition >= breathwork.repetitions) {
      return PhaseInfo(
        phaseIndex: breathwork.phases.length - 1,
        currentRepetition: breathwork.repetitions - 1,
        phaseStart: cycleDuration * breathwork.repetitions,
        phaseDuration: Duration.zero,
        isCompleted: true,
      );
    }

    // Calculate elapsed time within the current repetition cycle
    final elapsedInCycle = elapsed - (cycleDuration * currentRepetition);
    Duration phaseStart = Duration.zero;

    // Find the current phase within this repetition cycle
    for (int i = 0; i < breathwork.phases.length; i++) {
      final phaseDuration = Duration(seconds: breathwork.phases[i].duration);
      final phaseEnd = phaseStart + phaseDuration;

      if (elapsedInCycle < phaseEnd) {
        return PhaseInfo(
          phaseIndex: i,
          currentRepetition: currentRepetition,
          phaseStart: phaseStart + (cycleDuration * currentRepetition),
          phaseDuration: phaseDuration,
          isCompleted: false,
        );
      }

      phaseStart = phaseEnd;
    }

    // Shouldn't reach here, but return last phase of current repetition as fallback
    return PhaseInfo(
      phaseIndex: breathwork.phases.length - 1,
      currentRepetition: currentRepetition,
      phaseStart: phaseStart + (cycleDuration * currentRepetition),
      phaseDuration: Duration.zero,
      isCompleted: false,
    );
  }

  void _completeSession() {
    _sessionTimer?.cancel();

    _currentSession = _currentSession!.copyWith(
      status: BreathworkSessionStatus.completed,
      elapsedTime: _currentSession!.totalDuration,
    );

    _emitSessionUpdate();
  }

  Future<void> _cleanupCurrentSession() async {
    _sessionTimer?.cancel();
    _sessionStartTime = null;
    _pauseStartTime = null;
    _totalPausedDuration = Duration.zero;

    if (_currentSession != null) {
      _currentSession = _currentSession!.copyWith(
        status: BreathworkSessionStatus.idle,
      );
      _emitSessionUpdate();
    }
  }

  void _emitSessionUpdate() {
    // Emit synchronously - no need for microtask with broadcast streams
    if (!_sessionController.isClosed) {
      _sessionController.add(_currentSession);
    }
  }

  void dispose() {
    _sessionTimer?.cancel();
    _sessionController.close();
  }
}

// =============================================================================
// HELPER CLASSES
// =============================================================================

class SessionProgressInfo {
  final int breathworkIndex;
  final int phaseIndex;
  final bool isCompleted;

  const SessionProgressInfo({
    required this.breathworkIndex,
    required this.phaseIndex,
    required this.isCompleted,
  });
}

class PhaseInfo {
  final int phaseIndex;
  final int currentRepetition;
  final Duration phaseStart;
  final Duration phaseDuration;
  final bool isCompleted;

  const PhaseInfo({
    required this.phaseIndex,
    required this.currentRepetition,
    required this.phaseStart,
    required this.phaseDuration,
    required this.isCompleted,
  });
}
