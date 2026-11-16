import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/models/exam_document.dart';

void main() {
  test('exam document survives map serialization round trip', () {
    final original = ExamDocument(
      id: 'test-id', title: 'اختبار الرياضيات', subject: 'رياضيات',
      createdAt: DateTime.utc(2026, 1, 2),
      pages: const [ExamPage(elements: [
        ExamElement(id: 'e1', type: 'text', x: 10, y: 20,
          width: 200, height: 40, content: 'السؤال الأول'),
      ])],
    );
    final restored = ExamDocument.fromMap(original.toMap());
    expect(restored.title, original.title);
    expect(restored.pages.single.elements.single.content, 'السؤال الأول');
    expect(restored.schemaVersion, 1);
  });
}
