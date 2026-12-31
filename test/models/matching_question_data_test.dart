import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/models/matching_question_data.dart';
void main(){
  MatchingQuestionData sample({List<String> a=const ['one','two'],List<String> b=const ['uno']})=>MatchingQuestionData(headerA:'A',headerB:'B',itemsA:a,itemsB:b);
  test('round trips cell spacing, header colors and paragraphs', () {
    final value = MatchingQuestionData(
      headerA: 'A',
      headerB: 'B',
      itemsA: const ['one'],
      itemsB: const ['two'],
      headerColorA: 0xFF123456,
      headerSpacingA: const MatchingCellSpacing(top: 4, right: 8),
      cellSpacingA: const [MatchingCellSpacing(left: 100, bottom: 2)],
      paragraphsBelow: const ['ملاحظة أسفل الجدول'],
    );
    final decoded = MatchingQuestionData.tryDecode(value.encode());
    expect(decoded, isNotNull);
    expect(decoded!.headerColorA, 0xFF123456);
    expect(decoded.headerSpacingA.right, 8);
    expect(decoded.cellSpacingA.single.left, 100);
    expect(decoded.paragraphsBelow, ['ملاحظة أسفل الجدول']);
  });

  test('reads legacy matching data with zero spacing and no paragraphs', () {
    final legacy = MatchingQuestionData.fromMap({
      'version': 1,
      'header_a': 'A',
      'header_b': 'B',
      'items_a': ['one'],
      'items_b': ['two'],
      'numbering_a': 'digit',
      'numbering_b': 'arabicLetter',
    });
    expect(legacy.cellSpacingA.single.isZero, isTrue);
    expect(legacy.paragraphsBelow, isEmpty);
    expect(legacy.headerColorA, isNull);
  });

  test('round trip and unequal list lengths',(){final x=sample();expect(MatchingQuestionData.tryDecode(x.encode())!.toMap(),x.toMap());expect(x.itemsA.length,2);expect(x.itemsB.length,1);expect(x.labelForIndex(0,columnA:true),'1');});
  test('labels are computed dynamically after reorder or deletion',(){final x=sample().copyWith(itemsA:['first']);expect(x.labelForIndex(0,columnA:true),'1');final ar=sample().copyWith(numberingA:MatchingNumbering.arabicLetter);expect(ar.labelForIndex(1,columnA:true),'ب');final en=sample().copyWith(numberingB:MatchingNumbering.latinLetter);expect(en.labelForIndex(0,columnA:false),'a');});
  test('rejects malformed data and blank items',(){expect(MatchingQuestionData.tryDecode('bad'),isNull);expect(()=>sample(a:[' ']),throwsArgumentError);final map=sample().toMap()..['numbering_a']='bad';expect(()=>MatchingQuestionData.fromMap(map),throwsFormatException);});
}
