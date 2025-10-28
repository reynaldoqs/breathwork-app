import 'package:ai_breathing_app/core/domain/entities/breathwork.dart';
import 'package:ai_breathing_app/features/breathwork/domain/usecases/restart_breathwork_session.dart';
import 'package:ai_breathing_app/features/breathwork/domain/usecases/set_breathwork_session.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ai_breathing_app/features/breathwork/data/repositories/breathwork_session_repository_impl.dart';
import 'package:ai_breathing_app/features/breathwork/domain/entities/breathwork_session.dart';
import 'package:ai_breathing_app/features/breathwork/domain/repositories/breathwork_session_repository.dart';
import 'package:ai_breathing_app/features/breathwork/domain/usecases/start_breathwork_session.dart';
import 'package:ai_breathing_app/features/breathwork/domain/usecases/pause_breathwork_session.dart';
import 'package:ai_breathing_app/features/breathwork/domain/usecases/resume_breathwork_session.dart';
import 'package:ai_breathing_app/features/breathwork/domain/usecases/stop_breathwork_session.dart';

part 'breathwork_session_provider.g.dart';

@Riverpod(keepAlive: true)
BreathworkSessionRepository breathworkSessionRepository(Ref ref) {
  final repository = BreathworkSessionRepositoryImpl();
  ref.onDispose(() {
    repository.dispose();
  });

  return repository;
}

// use cases providers
@riverpod
SetBreathworkSession setBreathworkSession(Ref ref) {
  return SetBreathworkSession(ref.read(breathworkSessionRepositoryProvider));
}

@riverpod
StartBreathworkSession startBreathworkSession(Ref ref) {
  return StartBreathworkSession(ref.read(breathworkSessionRepositoryProvider));
}

@riverpod
PauseBreathworkSession pauseBreathworkSession(Ref ref) {
  return PauseBreathworkSession(ref.read(breathworkSessionRepositoryProvider));
}

@riverpod
ResumeBreathworkSession resumeBreathworkSession(Ref ref) {
  return ResumeBreathworkSession(ref.read(breathworkSessionRepositoryProvider));
}

@riverpod
StopBreathworkSession stopBreathworkSession(Ref ref) {
  return StopBreathworkSession(ref.read(breathworkSessionRepositoryProvider));
}

@riverpod
RestartBreathworkSessionUseCase restartBreathworkSession(Ref ref) {
  return RestartBreathworkSessionUseCase(
    ref.read(breathworkSessionRepositoryProvider),
  );
}

// stream providers
@riverpod
Stream<BreathworkSession?> breathworkSessionStream(Ref ref) {
  final repository = ref.watch(breathworkSessionRepositoryProvider);
  return repository.sessionStream;
}

// notifier providers
class BreathworkSessionState {
  final BreathworkSession? currentSession;
  final bool isLoading;
  final String? errorMessage;

  const BreathworkSessionState({
    this.currentSession,
    this.isLoading = false,
    this.errorMessage,
  });

  BreathworkSessionState copyWith({
    BreathworkSession? currentSession,
    bool? isLoading,
    String? errorMessage,
  }) {
    return BreathworkSessionState(
      currentSession: currentSession ?? this.currentSession,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  // Convenience getters
  bool get isOngoing => currentSession?.isOngoing ?? false;
  bool get isPaused => currentSession?.isPaused ?? false;
  bool get isCompleted => currentSession?.isCompleted ?? false;
  bool get isIdle => currentSession?.isIdle ?? true;
  double get progress => currentSession?.progress ?? 0.0;
  String get currentPhaseName =>
      currentSession?.currentPhase.name ?? BreathworkPhase.ready.name;
  Duration get elapsedTime => currentSession?.elapsedTime ?? Duration.zero;
  Duration get totalDuration => currentSession?.totalDuration ?? Duration.zero;
}

@riverpod
class BreathworkSessionNotifier extends _$BreathworkSessionNotifier {
  @override
  BreathworkSessionState build() {
    final sessionAsync = ref.watch(breathworkSessionStreamProvider);
    return sessionAsync.when(
      data: (session) {
        return BreathworkSessionState(currentSession: session);
      },
      loading: () {
        return const BreathworkSessionState(isLoading: true);
      },
      error: (error, _) {
        return BreathworkSessionState(errorMessage: error.toString());
      },
    );
  }

  Future<void> setSession(List<Breathwork> breathworks) async {
    final setUseCase = ref.read(setBreathworkSessionProvider);
    final result = await setUseCase(breathworks);

    result.fold((failure) {
      state = state.copyWith(isLoading: false, errorMessage: failure.message);
    }, (_) {});
  }

  Future<void> startSession() async {
    final startUseCase = ref.read(startBreathworkSessionProvider);
    final result = await startUseCase();

    result.fold((failure) {
      state = state.copyWith(isLoading: false, errorMessage: failure.message);
    }, (_) {});
  }

  Future<void> pauseSession() async {
    if (!state.isOngoing) return;

    final pauseUseCase = ref.read(pauseBreathworkSessionProvider);
    final result = await pauseUseCase();

    result.fold((failure) {
      state = state.copyWith(isLoading: false, errorMessage: failure.message);
    }, (_) {});
  }

  Future<void> resumeSession() async {
    if (!state.isPaused) return;

    final resumeUseCase = ref.read(resumeBreathworkSessionProvider);
    final result = await resumeUseCase();

    result.fold((failure) {
      state = state.copyWith(isLoading: false, errorMessage: failure.message);
    }, (_) {});
  }

  Future<void> stopSession() async {
    final stopUseCase = ref.read(stopBreathworkSessionProvider);
    final result = await stopUseCase();

    result.fold((failure) {
      state = state.copyWith(isLoading: false, errorMessage: failure.message);
    }, (_) {});
  }

  Future<void> restartSession() async {
    final restartUseCase = ref.read(restartBreathworkSessionProvider);
    final result = await restartUseCase();

    result.fold((failure) {
      state = state.copyWith(isLoading: false, errorMessage: failure.message);
    }, (_) {});
  }

  void loadSession(BreathworkSession session) {
    state = state.copyWith(currentSession: session, isLoading: false);
  }

  void clearError() {
    state = state.copyWith(errorMessage: null, isLoading: false);
  }
}
