import 'dart:convert';

/// Versioned, portable document model. Coordinates are logical A4 points.
class ExamDocument {
  ExamDocument({
    required this.id,
    required this.title,
    required this.subject,
    required this.createdAt,
    this.schemaVersion = 1,
    this.pages = const [ExamPage()],
  });

  final String id;
  final String title;
  final String subject;
  final DateTime createdAt;
  final int schemaVersion;
  final List<ExamPage> pages;

  Map<String, Object?> toMap() => {
    'id': id,
    'title': title,
    'subject': subject,
    'created_at': createdAt.toIso8601String(),
    'schema_version': schemaVersion,
    'document_json': jsonEncode({'pages': pages.map((p) => p.toMap()).toList()}),
  };

  factory ExamDocument.fromMap(Map<String, Object?> map) {
    final raw = jsonDecode(map['document_json']! as String) as Map<String, dynamic>;
    final pageData = raw['pages'] as List<dynamic>? ?? const [];
    return ExamDocument(
      id: map['id']! as String,
      title: map['title']! as String,
      subject: map['subject']! as String,
      createdAt: DateTime.parse(map['created_at']! as String),
      schemaVersion: map['schema_version'] as int? ?? 1,
      pages: pageData.map((e) => ExamPage.fromMap(e as Map<String, dynamic>)).toList(),
    );
  }
}

class ExamPage {
  const ExamPage({this.width = 595.0, this.height = 842.0, this.elements = const []});
  final double width;
  final double height;
  final List<ExamElement> elements;

  Map<String, Object?> toMap() => {
    'width': width, 'height': height,
    'elements': elements.map((e) => e.toMap()).toList(),
  };

  factory ExamPage.fromMap(Map<String, dynamic> map) => ExamPage(
    width: (map['width'] as num?)?.toDouble() ?? 595,
    height: (map['height'] as num?)?.toDouble() ?? 842,
    elements: (map['elements'] as List<dynamic>? ?? const [])
        .map((e) => ExamElement.fromMap(e as Map<String, dynamic>)).toList(),
  );
}

class ExamElement {
  const ExamElement({
    required this.id, required this.type, required this.x, required this.y,
    required this.width, required this.height, this.content = '',
  });
  final String id;
  final String type;
  final double x, y, width, height;
  final String content;

  Map<String, Object?> toMap() => {
    'id': id, 'type': type, 'x': x, 'y': y,
    'width': width, 'height': height, 'content': content,
  };

  factory ExamElement.fromMap(Map<String, dynamic> map) => ExamElement(
    id: map['id'] as String, type: map['type'] as String,
    x: (map['x'] as num).toDouble(), y: (map['y'] as num).toDouble(),
    width: (map['width'] as num).toDouble(), height: (map['height'] as num).toDouble(),
    content: map['content'] as String? ?? '',
  );
}
