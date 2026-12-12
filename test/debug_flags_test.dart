import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_board/core/debug/debug_flags.dart';

void main() {
  late ProviderContainer container;
  late DebugFlags flags;

  setUp(() {
    container = ProviderContainer.test();
    flags = container.read(debugFlagsProvider.notifier);
  });

  test('turning one switch on clears the others', () {
    flags.setFailLoad(value: true);
    expect(container.read(debugFlagsProvider).failLoad, isTrue);

    flags.setReturnEmpty(value: true);
    var state = container.read(debugFlagsProvider);
    expect(state.returnEmpty, isTrue);
    expect(state.failLoad, isFalse, reason: 'only one switch at a time');

    flags.setFailNextSave(value: true);
    state = container.read(debugFlagsProvider);
    expect(state.failNextSave, isTrue);
    expect(state.returnEmpty, isFalse);
    expect(state.failLoad, isFalse);
  });

  test('turning the active switch off leaves every switch off', () {
    flags.setFailLoad(value: true);
    flags.setFailLoad(value: false);

    final state = container.read(debugFlagsProvider);
    expect(state.failLoad, isFalse);
    expect(state.failNextSave, isFalse);
    expect(state.returnEmpty, isFalse);
  });

  test('the save failure clears itself once it has been used', () {
    flags.setFailNextSave(value: true);
    flags.consumeSaveFailure();

    expect(container.read(debugFlagsProvider).failNextSave, isFalse);
  });
}
