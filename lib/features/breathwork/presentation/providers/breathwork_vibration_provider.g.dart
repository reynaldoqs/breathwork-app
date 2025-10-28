// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'breathwork_vibration_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(vibrationService)
const vibrationServiceProvider = VibrationServiceProvider._();

final class VibrationServiceProvider
    extends
        $FunctionalProvider<
          VibrationService,
          VibrationService,
          VibrationService
        >
    with $Provider<VibrationService> {
  const VibrationServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'vibrationServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$vibrationServiceHash();

  @$internal
  @override
  $ProviderElement<VibrationService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  VibrationService create(Ref ref) {
    return vibrationService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VibrationService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VibrationService>(value),
    );
  }
}

String _$vibrationServiceHash() => r'91b0409804655c53d3e6e67e29d28b3d01a6d0f9';
