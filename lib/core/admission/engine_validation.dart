class EngineValidationResult {
  EngineValidationResult({
    required String engineId,
    required this.passed,
    String? reason,
  })  : engineId = _requiredEngineId(engineId),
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
  })  : engineId = _requiredEngineId(engineId),
        reason = _normalizeReason(reason);

  final String engineId;
  final bool passed;
  final String? reason;
}

String _requiredEngineId(String value) {
  final normalized = value.trim();
  if (normalized.isEmpty) {
    throw ArgumentError.value(value, 'engineId', 'engineId cannot be empty.');
  }
  return normalized;
}

String? _normalizeReason(String? value) {
  final normalized = value?.trim();
  return normalized == null || normalized.isEmpty ? null : normalized;
}
