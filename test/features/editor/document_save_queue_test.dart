import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/document_save_queue.dart';

void main() {
  test('serializes writes in request order without overlapping', () async {
    final queue = DocumentSaveQueue();
    final firstGate = Completer<void>();
    final events = <String>[];
    var activeWrites = 0;
    var maxActiveWrites = 0;

    Future<void> write(String name, {Future<void>? gate}) async {
      activeWrites++;
      if (activeWrites > maxActiveWrites) maxActiveWrites = activeWrites;
      events.add('$name:start');
      if (gate != null) await gate;
      events.add('$name:end');
      activeWrites--;
    }

    final first = queue.run(() => write('old', gate: firstGate.future));
    final second = queue.run(() => write('new'));
    await Future<void>.delayed(Duration.zero);

    expect(events, ['old:start']);
    expect(maxActiveWrites, 1);

    firstGate.complete();
    await Future.wait([first, second]);

    expect(events, ['old:start', 'old:end', 'new:start', 'new:end']);
    expect(maxActiveWrites, 1);
  });

  test('a failed write does not prevent the next snapshot from saving', () async {
    final queue = DocumentSaveQueue();
    var laterWriteCompleted = false;

    await expectLater(
      queue.run(() async => throw StateError('disk full')),
      throwsA(isA<StateError>()),
    );
    await queue.run(() async {
      laterWriteCompleted = true;
    });

    expect(laterWriteCompleted, isTrue);
  });
}
