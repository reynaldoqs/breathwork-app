// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(authRemoteDataSource)
const authRemoteDataSourceProvider = AuthRemoteDataSourceProvider._();

final class AuthRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          AuthRemoteDataSource,
          AuthRemoteDataSource,
          AuthRemoteDataSource
        >
    with $Provider<AuthRemoteDataSource> {
  const AuthRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<AuthRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AuthRemoteDataSource create(Ref ref) {
    return authRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthRemoteDataSource>(value),
    );
  }
}

String _$authRemoteDataSourceHash() =>
    r'5b8520f2ce6caea6de33887a74cb062cb77c917d';

@ProviderFor(authRepository)
const authRepositoryProvider = AuthRepositoryProvider._();

final class AuthRepositoryProvider
    extends $FunctionalProvider<AuthRepository, AuthRepository, AuthRepository>
    with $Provider<AuthRepository> {
  const AuthRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authRepositoryHash();

  @$internal
  @override
  $ProviderElement<AuthRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AuthRepository create(Ref ref) {
    return authRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthRepository>(value),
    );
  }
}

String _$authRepositoryHash() => r'a015609d59a16027803f421f4b5143f58797955f';

@ProviderFor(authSignInUseCase)
const authSignInUseCaseProvider = AuthSignInUseCaseProvider._();

final class AuthSignInUseCaseProvider
    extends
        $FunctionalProvider<
          AuthSignInUseCase,
          AuthSignInUseCase,
          AuthSignInUseCase
        >
    with $Provider<AuthSignInUseCase> {
  const AuthSignInUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authSignInUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authSignInUseCaseHash();

  @$internal
  @override
  $ProviderElement<AuthSignInUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AuthSignInUseCase create(Ref ref) {
    return authSignInUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthSignInUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthSignInUseCase>(value),
    );
  }
}

String _$authSignInUseCaseHash() => r'cb49ea920f34d550c4b74b16c40c4d4de3f3a459';

@ProviderFor(authSignUpUseCase)
const authSignUpUseCaseProvider = AuthSignUpUseCaseProvider._();

final class AuthSignUpUseCaseProvider
    extends
        $FunctionalProvider<
          AuthSignUpUseCase,
          AuthSignUpUseCase,
          AuthSignUpUseCase
        >
    with $Provider<AuthSignUpUseCase> {
  const AuthSignUpUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authSignUpUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authSignUpUseCaseHash();

  @$internal
  @override
  $ProviderElement<AuthSignUpUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AuthSignUpUseCase create(Ref ref) {
    return authSignUpUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthSignUpUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthSignUpUseCase>(value),
    );
  }
}

String _$authSignUpUseCaseHash() => r'c3eef0b5e9d0423312469b8218dac1de7f675bfe';

@ProviderFor(authSignOutUseCase)
const authSignOutUseCaseProvider = AuthSignOutUseCaseProvider._();

final class AuthSignOutUseCaseProvider
    extends
        $FunctionalProvider<
          AuthSignOutUseCase,
          AuthSignOutUseCase,
          AuthSignOutUseCase
        >
    with $Provider<AuthSignOutUseCase> {
  const AuthSignOutUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authSignOutUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authSignOutUseCaseHash();

  @$internal
  @override
  $ProviderElement<AuthSignOutUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AuthSignOutUseCase create(Ref ref) {
    return authSignOutUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthSignOutUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthSignOutUseCase>(value),
    );
  }
}

String _$authSignOutUseCaseHash() =>
    r'6b9ea791ded5f2508a9bd3a83465d5d48d3b86f8';

@ProviderFor(authStateChangesUseCase)
const authStateChangesUseCaseProvider = AuthStateChangesUseCaseProvider._();

final class AuthStateChangesUseCaseProvider
    extends
        $FunctionalProvider<
          AuthStateChangesUseCase,
          AuthStateChangesUseCase,
          AuthStateChangesUseCase
        >
    with $Provider<AuthStateChangesUseCase> {
  const AuthStateChangesUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authStateChangesUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authStateChangesUseCaseHash();

  @$internal
  @override
  $ProviderElement<AuthStateChangesUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AuthStateChangesUseCase create(Ref ref) {
    return authStateChangesUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthStateChangesUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthStateChangesUseCase>(value),
    );
  }
}

String _$authStateChangesUseCaseHash() =>
    r'2c8528c0a245aded18d6159a6e5c37477ffca2e1';

@ProviderFor(authStateChangesStream)
const authStateChangesStreamProvider = AuthStateChangesStreamProvider._();

final class AuthStateChangesStreamProvider
    extends $FunctionalProvider<AsyncValue<User?>, User?, Stream<User?>>
    with $FutureModifier<User?>, $StreamProvider<User?> {
  const AuthStateChangesStreamProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authStateChangesStreamProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authStateChangesStreamHash();

  @$internal
  @override
  $StreamProviderElement<User?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<User?> create(Ref ref) {
    return authStateChangesStream(ref);
  }
}

String _$authStateChangesStreamHash() =>
    r'ff4ff9a6c54ee81ddde50d107516f0c08bdfbe61';

@ProviderFor(AuthNotifier)
const authProvider = AuthNotifierProvider._();

final class AuthNotifierProvider
    extends $NotifierProvider<AuthNotifier, AuthState> {
  const AuthNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authNotifierHash();

  @$internal
  @override
  AuthNotifier create() => AuthNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthState>(value),
    );
  }
}

String _$authNotifierHash() => r'cada4c73cbc0095f3ba522b627c8967b7bb79774';

abstract class _$AuthNotifier extends $Notifier<AuthState> {
  AuthState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AuthState, AuthState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AuthState, AuthState>,
              AuthState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
