class DocumentId {
  DocumentId(String value) : value = _required(value, 'DocumentId');

  final String value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is DocumentId && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

class Revision {
  Revision(this.value) {
    if (value < 0) {
      throw ArgumentError.value(value, 'value', 'Revision must be non-negative.');
    }
  }

  final int value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Revision && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value.toString();
}

class OperationId {
  OperationId(String value) : value = _required(value, 'OperationId');

  final String value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is OperationId && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

class CandidateDigest {
  CandidateDigest(String value) : value = _normalize(value);

  final String value;

  static String _normalize(String value) {
    final normalized = value.trim().toLowerCase();
    if (normalized.isEmpty) {
      throw ArgumentError.value(value, 'value', 'CandidateDigest cannot be empty.');
    }
    return normalized;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CandidateDigest && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

String _required(String value, String name) {
  final normalized = value.trim();
  if (normalized.isEmpty) {
    throw ArgumentError.value(value, name, '$name cannot be empty.');
  }
  return normalized;
}
