// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'breathwork_voice_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(flutterTtsService)
const flutterTtsServiceProvider = FlutterTtsServiceProvider._();

final class FlutterTtsServiceProvider
    extends
        $FunctionalProvider<
          FlutterTtsServiceImpl,
          FlutterTtsServiceImpl,
          FlutterTtsServiceImpl
        >
    with $Provider<FlutterTtsServiceImpl> {
  const FlutterTtsServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'flutterTtsServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$flutterTtsServiceHash();

  @$internal
  @override
  $ProviderElement<FlutterTtsServiceImpl> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FlutterTtsServiceImpl create(Ref ref) {
    return flutterTtsService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FlutterTtsServiceImpl value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FlutterTtsServiceImpl>(value),
    );
  }
}

String _$flutterTtsServiceHash() => r'd0e78d175c3f19c9782adf43bd06a6136722fb14';

@ProviderFor(breathworkVoiceRepository)
const breathworkVoiceRepositoryProvider = BreathworkVoiceRepositoryProvider._();

final class BreathworkVoiceRepositoryProvider
    extends
        $FunctionalProvider<
          BreathworkVoiceRepository,
          BreathworkVoiceRepository,
          BreathworkVoiceRepository
        >
    with $Provider<BreathworkVoiceRepository> {
  const BreathworkVoiceRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'breathworkVoiceRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$breathworkVoiceRepositoryHash();

  @$internal
  @override
  $ProviderElement<BreathworkVoiceRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  BreathworkVoiceRepository create(Ref ref) {
    return breathworkVoiceRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BreathworkVoiceRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BreathworkVoiceRepository>(value),
    );
  }
}

String _$breathworkVoiceRepositoryHash() =>
    r'd6b4f0663e93a572fae4175ae706557550c44b23';

@ProviderFor(speakBreathworkPhase)
const speakBreathworkPhaseProvider = SpeakBreathworkPhaseProvider._();

final class SpeakBreathworkPhaseProvider
    extends
        $FunctionalProvider<
          SpeakBreathworkPhase,
          SpeakBreathworkPhase,
          SpeakBreathworkPhase
        >
    with $Provider<SpeakBreathworkPhase> {
  const SpeakBreathworkPhaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'speakBreathworkPhaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$speakBreathworkPhaseHash();

  @$internal
  @override
  $ProviderElement<SpeakBreathworkPhase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SpeakBreathworkPhase create(Ref ref) {
    return speakBreathworkPhase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SpeakBreathworkPhase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SpeakBreathworkPhase>(value),
    );
  }
}

String _$speakBreathworkPhaseHash() =>
    r'52fd5a92b4001ad90261e8e7e394210fce8eaa95';

@ProviderFor(BreathworkVoiceNotifier)
const breathworkVoiceProvider = BreathworkVoiceNotifierProvider._();

final class BreathworkVoiceNotifierProvider
    extends $NotifierProvider<BreathworkVoiceNotifier, BreathWorkVoiceState> {
  const BreathworkVoiceNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'breathworkVoiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$breathworkVoiceNotifierHash();

  @$internal
  @override
  BreathworkVoiceNotifier create() => BreathworkVoiceNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BreathWorkVoiceState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BreathWorkVoiceState>(value),
    );
  }
}

String _$breathworkVoiceNotifierHash() =>
    r'32625acd5935679e241c4fed0e27542c6453485e';

abstract class _$BreathworkVoiceNotifier
    extends $Notifier<BreathWorkVoiceState> {
  BreathWorkVoiceState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<BreathWorkVoiceState, BreathWorkVoiceState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<BreathWorkVoiceState, BreathWorkVoiceState>,
              BreathWorkVoiceState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
