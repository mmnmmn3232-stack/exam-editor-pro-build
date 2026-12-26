class EngineValidationResult {
  EngineValidationResult({
    required String engineId,
    required this.passed,
    String? reason,
  })  : engineId = normalizeEngineId(engineId),
        reason = _normalizeReason(reason);

  final String engineId;
  final bool passed;
  final String? reason;
}

class EngineValidationRef {
  EngineValidationRef({
    required String engineId,
    required this.passed,
    String? reason,
  })  : engineId = normalizeEngineId(engineId),
        reason = _normalizeReason(reason);

  final String engineId;
  final bool passed;
  final String? reason;
}

/// Returns the single canonical representation used for storage and comparison.
String normalizeEngineId(String value) {
  final normalized = value.trim().toUpperCase();
  if (normalized.isEmpty) {
    throw ArgumentError.value(value, 'engineId', 'engineId cannot be empty.');
  }
  return normalized;
}

String? _normalizeReason(String? value) {
  final normalized = value?.trim();
  return normalized == null || normalized.isEmpty ? null : normalized;
}
