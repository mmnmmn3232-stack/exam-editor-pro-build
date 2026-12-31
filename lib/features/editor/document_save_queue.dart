/// Serializes document persistence requests in invocation order.
///
/// A failed write does not poison the queue; later snapshots still run.
class DocumentSaveQueue {
  Future<void> _tail = Future<void>.value();

  Future<void> run(Future<void> Function() operation) {
    final result = _tail.then((_) => operation());
    _tail = result.then<void>(
      (_) {},
      onError: (Object _, StackTrace __) {},
    );
    return result;
  }
}
