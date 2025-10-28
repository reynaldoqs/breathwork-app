import 'package:ai_breathing_app/core/data/datasources/auth_remote_data_source.dart';
import 'package:ai_breathing_app/core/data/repositories/auth_repository_impl.dart';
import 'package:ai_breathing_app/core/domain/entities/user.dart';
import 'package:ai_breathing_app/core/domain/repositories/auth_repository.dart';
import 'package:ai_breathing_app/core/domain/usecases/auth_sign_in.dart';
import 'package:ai_breathing_app/core/domain/usecases/auth_sign_out.dart';
import 'package:ai_breathing_app/core/domain/usecases/auth_sign_up.dart';
import 'package:ai_breathing_app/core/domain/usecases/auth_state_changes.dart';
import 'package:ai_breathing_app/core/providers/app_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_provider.g.dart';

// Remote data source provider
@riverpod
AuthRemoteDataSource authRemoteDataSource(Ref ref) {
  return AuthRemoteDataSourceImpl(
    supabaseClient: ref.read(supabaseClientProvider),
  );
}

// Repository provider
@riverpod
AuthRepository authRepository(Ref ref) {
  return AuthRepositoryImpl(
    remoteDataSource: ref.watch(authRemoteDataSourceProvider),
  );
}

// Use cases providers
@riverpod
AuthSignInUseCase authSignInUseCase(Ref ref) {
  return AuthSignInUseCase(ref.watch(authRepositoryProvider));
}

@riverpod
AuthSignUpUseCase authSignUpUseCase(Ref ref) {
  return AuthSignUpUseCase(ref.watch(authRepositoryProvider));
}

@riverpod
AuthSignOutUseCase authSignOutUseCase(Ref ref) {
  return AuthSignOutUseCase(ref.watch(authRepositoryProvider));
}

@riverpod
AuthStateChangesUseCase authStateChangesUseCase(Ref ref) {
  return AuthStateChangesUseCase(ref.watch(authRepositoryProvider));
}

// Stream provider
@riverpod
Stream<User?> authStateChangesStream(Ref ref) {
  return ref.watch(authStateChangesUseCaseProvider).call();
}

// Auth notifier provider
class AuthState {
  final User? user;
  final bool isLoading;
  final String? error;
  final bool isAuthenticated;

  const AuthState({
    this.user,
    this.isLoading = false,
    this.error,
    this.isAuthenticated = false,
  });

  AuthState copyWith({
    User? user,
    bool? isLoading,
    String? error,
    bool? isAuthenticated,
  }) {
    return AuthState(
      user: user,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AuthState &&
        other.user == user &&
        other.isLoading == isLoading &&
        other.error == error &&
        other.isAuthenticated == isAuthenticated;
  }

  @override
  int get hashCode =>
      user.hashCode ^
      isLoading.hashCode ^
      error.hashCode ^
      isAuthenticated.hashCode;
}

@riverpod
class AuthNotifier extends _$AuthNotifier {
  @override
  AuthState build() {
    ref.listen(authStateChangesStreamProvider, (previous, next) {
      next.when(
        data: (user) {
          if (user != null) {
            state = state.copyWith(
              user: user,
              isAuthenticated: true,
              error: null,
            );
          } else {
            state = state.copyWith(
              user: null,
              isAuthenticated: false,
              error: null,
            );
          }
        },
        loading: () {
          state = state.copyWith(isLoading: true);
        },
        error: (error, stackTrace) {
          state = state.copyWith(
            error: error.toString(),
            isAuthenticated: false,
          );
        },
      );
    });
    return const AuthState();
  }

  Future<void> signIn({required String email, required String password}) async {
    state = state.copyWith(isLoading: true);
    final result = await ref
        .read(authSignInUseCaseProvider)
        .call(email: email, password: password);
    state = state.copyWith(isLoading: false);
    result.fold((failure) {
      state = state.copyWith(error: failure.message, isLoading: false);
    }, (_) {});
  }

  Future<void> signUp({required String email, required String password}) async {
    state = state.copyWith(isLoading: true);
    final result = await ref
        .read(authSignUpUseCaseProvider)
        .call(email: email, password: password);
    state = state.copyWith(isLoading: false);
    result.fold((failure) {
      state = state.copyWith(error: failure.message, isLoading: false);
    }, (_) {});
  }

  Future<void> signOut() async {
    state = state.copyWith(isLoading: true);
    final result = await ref.read(authSignOutUseCaseProvider).call();
    state = state.copyWith(isLoading: false);
    result.fold((failure) {
      state = state.copyWith(error: failure.message, isLoading: false);
    }, (_) {});
  }
}
