import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'debug_flags.freezed.dart';
part 'debug_flags.g.dart';

/// The debug switches that drive the mock API's failure paths.
@freezed
abstract class DebugFlagsState with _$DebugFlagsState {
  const factory DebugFlagsState({
    @Default(false) bool failNextLoad,
    @Default(false) bool failNextSave,
    @Default(false) returnEmpty,
  }) = _DebugFlagsState;
}

/// Read/consume seam the mock adapter talks to, so the data layer never
/// depends on the presentation layer.
abstract interface class MockApiControl {
  bool get failNextLoad;
  bool get failNextSave;
  bool get returnEmpty;
  void consumeLoadFailure();
  void consumeSaveFailure();
}

@Riverpod(keepAlive: true)
class DebugFlags extends _$DebugFlags implements MockApiControl {
  @override
  DebugFlagsState build() => const DebugFlagsState();

  @override
  bool get failNextLoad => state.failNextLoad;

  @override
  bool get failNextSave => state.failNextSave;

  @override
  bool get returnEmpty => state.returnEmpty;

  void setFailNextLoad({required bool value}) =>
      state = state.copyWith(failNextLoad: value);

  void setFailNextSave({required bool value}) =>
      state = state.copyWith(failNextSave: value);

  void setReturnEmpty({required bool value}) =>
      state = state.copyWith(returnEmpty: value);

  @override
  void consumeLoadFailure() => state = state.copyWith(failNextLoad: false);

  @override
  void consumeSaveFailure() => state = state.copyWith(failNextSave: false);
}
