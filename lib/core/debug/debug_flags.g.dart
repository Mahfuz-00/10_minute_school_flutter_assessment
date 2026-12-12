// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'debug_flags.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(DebugFlags)
const debugFlagsProvider = DebugFlagsProvider._();

final class DebugFlagsProvider
    extends $NotifierProvider<DebugFlags, DebugFlagsState> {
  const DebugFlagsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'debugFlagsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$debugFlagsHash();

  @$internal
  @override
  DebugFlags create() => DebugFlags();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DebugFlagsState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DebugFlagsState>(value),
    );
  }
}

String _$debugFlagsHash() => r'b3121ac04e30f86d663ce8fdcab50fd488450b88';

abstract class _$DebugFlags extends $Notifier<DebugFlagsState> {
  DebugFlagsState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<DebugFlagsState, DebugFlagsState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DebugFlagsState, DebugFlagsState>,
              DebugFlagsState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
