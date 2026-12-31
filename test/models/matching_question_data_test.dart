import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/models/matching_question_data.dart';
void main(){
  MatchingQuestionData sample({List<String> a=const ['one','two'],List<String> b=const ['uno']})=>MatchingQuestionData(headerA:'A',headerB:'B',itemsA:a,itemsB:b);
  test('round trip and unequal list lengths',(){final x=sample();expect(MatchingQuestionData.tryDecode(x.encode())!.toMap(),x.toMap());expect(x.itemsA.length,2);expect(x.itemsB.length,1);expect(x.labelForIndex(0,columnA:true),'1');});
  test('labels are computed dynamically after reorder or deletion',(){final x=sample().copyWith(itemsA:['first']);expect(x.labelForIndex(0,columnA:true),'1');final ar=sample().copyWith(numberingA:MatchingNumbering.arabicLetter);expect(ar.labelForIndex(1,columnA:true),'ب');final en=sample().copyWith(numberingB:MatchingNumbering.latinLetter);expect(en.labelForIndex(0,columnA:false),'a');});
  test('rejects malformed data and blank items',(){expect(MatchingQuestionData.tryDecode('bad'),isNull);expect(()=>sample(a:[' ']),throwsArgumentError);final map=sample().toMap()..['numbering_a']='bad';expect(()=>MatchingQuestionData.fromMap(map),throwsFormatException);});
}
