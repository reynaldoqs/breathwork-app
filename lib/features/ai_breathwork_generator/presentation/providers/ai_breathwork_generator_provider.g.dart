// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_breathwork_generator_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(openAiBreathworkDataSource)
const openAiBreathworkDataSourceProvider =
    OpenAiBreathworkDataSourceProvider._();

final class OpenAiBreathworkDataSourceProvider
    extends
        $FunctionalProvider<
          OpenAiBreathworkDataSource,
          OpenAiBreathworkDataSource,
          OpenAiBreathworkDataSource
        >
    with $Provider<OpenAiBreathworkDataSource> {
  const OpenAiBreathworkDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'openAiBreathworkDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$openAiBreathworkDataSourceHash();

  @$internal
  @override
  $ProviderElement<OpenAiBreathworkDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  OpenAiBreathworkDataSource create(Ref ref) {
    return openAiBreathworkDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OpenAiBreathworkDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OpenAiBreathworkDataSource>(value),
    );
  }
}

String _$openAiBreathworkDataSourceHash() =>
    r'0c037f4b15ef86a9cd69f9ce1281818687bf79bd';

@ProviderFor(aiBreathworkRepository)
const aiBreathworkRepositoryProvider = AiBreathworkRepositoryProvider._();

final class AiBreathworkRepositoryProvider
    extends
        $FunctionalProvider<
          AiBreathworkRepository,
          AiBreathworkRepository,
          AiBreathworkRepository
        >
    with $Provider<AiBreathworkRepository> {
  const AiBreathworkRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'aiBreathworkRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$aiBreathworkRepositoryHash();

  @$internal
  @override
  $ProviderElement<AiBreathworkRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AiBreathworkRepository create(Ref ref) {
    return aiBreathworkRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AiBreathworkRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AiBreathworkRepository>(value),
    );
  }
}

String _$aiBreathworkRepositoryHash() =>
    r'88a47c223ecba3711155e2ac216d979e8dcad51e';

@ProviderFor(generateBreathwork)
const generateBreathworkProvider = GenerateBreathworkProvider._();

final class GenerateBreathworkProvider
    extends
        $FunctionalProvider<
          GenerateBreathwork,
          GenerateBreathwork,
          GenerateBreathwork
        >
    with $Provider<GenerateBreathwork> {
  const GenerateBreathworkProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'generateBreathworkProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$generateBreathworkHash();

  @$internal
  @override
  $ProviderElement<GenerateBreathwork> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GenerateBreathwork create(Ref ref) {
    return generateBreathwork(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GenerateBreathwork value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GenerateBreathwork>(value),
    );
  }
}

String _$generateBreathworkHash() =>
    r'fd73d2c7548f9333713b06334d818c8502fde9db';

@ProviderFor(AiBreathworkGenerator)
const aiBreathworkGeneratorProvider = AiBreathworkGeneratorProvider._();

final class AiBreathworkGeneratorProvider
    extends
        $NotifierProvider<AiBreathworkGenerator, AiBreathworkGeneratorState> {
  const AiBreathworkGeneratorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'aiBreathworkGeneratorProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$aiBreathworkGeneratorHash();

  @$internal
  @override
  AiBreathworkGenerator create() => AiBreathworkGenerator();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AiBreathworkGeneratorState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AiBreathworkGeneratorState>(value),
    );
  }
}

String _$aiBreathworkGeneratorHash() =>
    r'f58dac34b536ea4b156cb448ccc77697806f982b';

abstract class _$AiBreathworkGenerator
    extends $Notifier<AiBreathworkGeneratorState> {
  AiBreathworkGeneratorState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<AiBreathworkGeneratorState, AiBreathworkGeneratorState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AiBreathworkGeneratorState,
                AiBreathworkGeneratorState
              >,
              AiBreathworkGeneratorState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
