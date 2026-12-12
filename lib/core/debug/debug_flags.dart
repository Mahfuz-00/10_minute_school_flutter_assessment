import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'debug_flags.freezed.dart';
part 'debug_flags.g.dart';

/// The debug switches that drive the mock API's failure paths.
///
/// They are mutually exclusive: turning one on clears the rest, so exactly one
/// failure mode is active at a time.
@freezed
abstract class DebugFlagsState with _$DebugFlagsState {
  const factory DebugFlagsState({
    @Default(false) bool failLoad,
    @Default(false) bool failNextSave,
    @Default(false) bool returnEmpty,
  }) = _DebugFlagsState;
}

/// Seam the mock adapter talks to, so the data layer never depends on the
/// presentation layer.
abstract interface class MockApiControl {
  /// Sticky: every load fails until the switch is turned off.
  bool get failLoad;

  /// One shot: the next save fails, then this clears itself.
  bool get failNextSave;

  bool get returnEmpty;

  void consumeSaveFailure();
}

@Riverpod(keepAlive: true)
class DebugFlags extends _$DebugFlags implements MockApiControl {
  @override
  DebugFlagsState build() => const DebugFlagsState();

  @override
  bool get failLoad => state.failLoad;

  @override
  bool get failNextSave => state.failNextSave;

  @override
  bool get returnEmpty => state.returnEmpty;

  void setFailLoad({required bool value}) => state = value
      ? const DebugFlagsState(failLoad: true)
      : const DebugFlagsState();

  void setFailNextSave({required bool value}) => state = value
      ? const DebugFlagsState(failNextSave: true)
      : const DebugFlagsState();

  void setReturnEmpty({required bool value}) => state = value
      ? const DebugFlagsState(returnEmpty: true)
      : const DebugFlagsState();

  @override
  void consumeSaveFailure() => state = const DebugFlagsState();
}
