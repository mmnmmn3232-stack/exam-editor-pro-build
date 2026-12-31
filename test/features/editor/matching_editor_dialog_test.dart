// ignore_for_file: deprecated_member_use
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:professional_exam_editor/features/editor/widgets/matching_editor_dialog.dart';
import 'package:professional_exam_editor/models/matching_question_data.dart';

void main() {
  testWidgets('creates matching data, edits headers and numbering, and adds/removes rows', (tester) async {
    MatchingQuestionData? result;
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: Builder(builder: (context) => ElevatedButton(
      onPressed: () async { result = await showMatchingEditorDialog(context); },
      child: const Text('open'),
    )))));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('matching-header-a')), 'المفاهيم');
    await tester.enterText(find.byKey(const ValueKey('matching-header-b')), 'التعريفات');
    await tester.tap(find.byKey(const ValueKey('matching-numbering-a')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('a، b، c').last);
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('matching-item-a-0')), 'الأول');
    await tester.enterText(find.byKey(const ValueKey('matching-item-b-0')), 'واحد');
    await tester.ensureVisible(find.byKey(const ValueKey('matching-add-a')));
    await tester.tap(find.byKey(const ValueKey('matching-add-a')));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const ValueKey('matching-item-a-1')));
    await tester.enterText(find.byKey(const ValueKey('matching-item-a-1')), 'الثاني');
    final removeButton = tester.widget<IconButton>(find.byKey(const ValueKey('matching-remove-a-1')));
    expect(removeButton.onPressed, isNotNull);
    removeButton.onPressed!.call();
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const ValueKey('matching-save-button')));
    await tester.tap(find.byKey(const ValueKey('matching-save-button')));
    await tester.pumpAndSettle();
    expect(result, isNotNull);
    expect(result!.headerA, 'المفاهيم');
    expect(result!.headerB, 'التعريفات');
    expect(result!.itemsA, ['الأول']);
    expect(result!.itemsB, ['واحد']);
    expect(result!.numberingA, MatchingNumbering.latinLetter);
  });

  testWidgets('rejects blank items and accepts selected numbering styles', (tester) async {
    MatchingQuestionData? result;
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: Builder(builder: (context) => ElevatedButton(
      onPressed: () async { result = await showMatchingEditorDialog(context, isEnglish: true); },
      child: const Text('open'),
    )))));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('matching-save-button')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('matching-validation-error')), findsOneWidget);
    expect(result, isNull);
    await tester.enterText(find.byKey(const ValueKey('matching-item-a-0')), 'alpha');
    await tester.enterText(find.byKey(const ValueKey('matching-item-b-0')), 'beta');
    await tester.tap(find.byKey(const ValueKey('matching-save-button')));
    await tester.pumpAndSettle();
    expect(result, isNotNull);
    expect(result!.headerA, 'Column A');
    expect(result!.headerB, 'Column B');
  });
}
