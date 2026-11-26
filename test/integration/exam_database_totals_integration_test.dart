import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:professional_exam_editor/data/exam_database.dart';
import 'package:professional_exam_editor/models/exam_document.dart';
import 'package:professional_exam_editor/widgets/exam_grade_grid.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
  });

  test('SQLite close and reopen preserves question marks and page/exam totals', () async {
    final directory = await Directory.systemTemp.createTemp('exam-totals-');
    final databasePath = p.join(directory.path, 'exam.db');
    final firstConnection = ExamDatabase.forTesting(
      factory: databaseFactoryFfi,
      databasePath: databasePath,
    );
    final document = ExamDocument(
      id: 'sqlite-totals-test',
      title: 'اختبار حفظ الدرجات',
      subject: 'الرياضيات',
      createdAt: DateTime.utc(2026, 11, 26),
      pages: const [
        ExamPage(elements: [
          ExamElement(
            id: 'q1-segment', type: 'question', x: 10, y: 100,
            width: 300, height: 40, content: 'السؤال الأول',
            sideLabelLeft: '4', questionGroupId: 'q1',
          ),
          ExamElement(
            id: 'q2-segment', type: 'question', x: 10, y: 150,
            width: 300, height: 40, content: 'السؤال الثاني',
            sideLabelLeft: '6', questionGroupId: 'q2',
          ),
        ]),
        ExamPage(elements: [
          ExamElement(
            id: 'q3-segment', type: 'question', x: 10, y: 100,
            width: 300, height: 40, content: 'السؤال الثالث',
            sideLabelLeft: '3', questionGroupId: 'q3',
          ),
          ExamElement(
            id: 'q4-segment', type: 'question', x: 10, y: 150,
            width: 300, height: 40, content: 'السؤال الرابع',
            sideLabelLeft: '7', questionGroupId: 'q4',
          ),
        ]),
      ],
    );

    try {
      await firstConnection.save(document);
      await firstConnection.close();

      final reopenedConnection = ExamDatabase.forTesting(
        factory: databaseFactoryFfi,
        databasePath: databasePath,
      );
      try {
        final restored = (await reopenedConnection.all()).single;
        expect(restored.id, document.id);
        final grades = <String, int?>{
          for (final page in restored.pages)
            for (final question in page.elements.where((e) => e.type == 'question'))
              question.questionGroupId!: int.tryParse(question.sideLabelLeft),
        };
        const examIds = ['q1', 'q2', 'q3', 'q4'];
        final firstPage = ExamGradeGridLayout.valuesForPage(
          1,
          totalPages: 2,
          questionIds: const ['q1', 'q2'],
          allQuestionIds: examIds,
          questionGradesById: grades,
        );
        final finalPage = ExamGradeGridLayout.valuesForPage(
          2,
          totalPages: 2,
          questionIds: const ['q3', 'q4'],
          allQuestionIds: examIds,
          questionGradesById: grades,
        );

        expect(firstPage[17], '10 درجات');
        expect(finalPage[12], '10 درجات');
        expect(finalPage[17], '20 درجة');
      } finally {
        await reopenedConnection.close();
      }
    } finally {
      await firstConnection.close();
      await directory.delete(recursive: true);
    }
  });
}
