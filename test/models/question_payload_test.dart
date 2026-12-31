import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/models/exam_document.dart';
import 'package:professional_exam_editor/models/exam_table_data.dart';
import 'package:professional_exam_editor/models/matching_question_data.dart';
import 'package:professional_exam_editor/models/question_payload.dart';
void main(){
  ExamTableData table()=>ExamTableData(columns:2,rows:1,hasHeaderRow:true,cells:const [['H1','H2']]);
  MatchingQuestionData matching()=>MatchingQuestionData(headerA:'A',headerB:'B',itemsA:const ['x'],itemsB:const ['y']);
  QuestionAttachment ta(String id)=>QuestionAttachment(id:id,kind:QuestionAttachmentKind.table,tableData:table());
  QuestionAttachment ma(String id)=>QuestionAttachment(id:id,kind:QuestionAttachmentKind.matching,matchingData:matching());
  test('round trips both attachment kinds in one payload',(){final p=QuestionPayload(text:'Q').addAttachment(QuestionAttachmentSlot.top,ta('t')).addAttachment(QuestionAttachmentSlot.right,ma('m'));final parsed=parseQuestionContent(p.encode()) as StructuredQuestionPayload;expect(parsed.payload.encode(),p.encode());expect(parsed.payload.slots[QuestionAttachmentSlot.right]!.single.kind,QuestionAttachmentKind.matching);});
  test('ordinary brace-prefixed text remains literal',(){const raw='{مجموعة الأعداد} نص';final p=parseQuestionContent(raw);expect(p,isA<PlainQuestionText>());expect(serializeParsedQuestionContent(p),raw);});
  test('version 99 and malformed JSON remain opaque',(){final raw='{"${QuestionPayload.marker}":99,"x":1}';const malformed='{"__noon_question_payload__":';expect((parseQuestionContent(raw) as OpaqueQuestionPayload).reason,OpaqueReason.unsupportedVersion);expect((parseQuestionContent(malformed) as OpaqueQuestionPayload).reason,OpaqueReason.malformedJson);expect(serializeParsedQuestionContent(parseQuestionContent(raw)),raw);});
  test('document round trip preserves table and matching payload structure and order',(){
    final payload=QuestionPayload(text:'سؤال مركب',slots:{
      QuestionAttachmentSlot.top:[ta('table-first'),ma('matching-second')],
      QuestionAttachmentSlot.bottom:[ma('matching-third')],
    });
    final doc=ExamDocument(id:'doc',title:'t',subject:'s',createdAt:DateTime.utc(2026),pages:[
      ExamPage(id:'page',elements:[
        ExamElement(id:'q',type:'question',x:0,y:0,width:100,height:80,content:payload.encode()),
      ]),
    ]);
    final restored=ExamDocument.fromMap(doc.toMap());
    final raw=restored.pages.single.elements.single.content;
    final parsed=parseQuestionContent(raw) as StructuredQuestionPayload;
    expect(parsed.payload.text,'سؤال مركب');
    expect(parsed.payload.slots[QuestionAttachmentSlot.top]!.map((x)=>x.id).toList(),['table-first','matching-second']);
    expect(parsed.payload.slots[QuestionAttachmentSlot.top]!.map((x)=>x.kind).toList(),[QuestionAttachmentKind.table,QuestionAttachmentKind.matching]);
    expect(parsed.payload.slots[QuestionAttachmentSlot.bottom]!.single.id,'matching-third');
    expect(parsed.payload.encode(),payload.encode());
  });
  test('opaque content survives full document rebuild while another question changes',(){
    final raw='{"${QuestionPayload.marker}":99, "future": [1, 2]}';
    final doc=ExamDocument(id:'d',title:'t',subject:'s',createdAt:DateTime.utc(2026),pages:[ExamPage(id:'p',elements:[ExamElement(id:'o',type:'question',x:0,y:0,width:100,height:20,content:raw),ExamElement(id:'q',type:'question',x:0,y:30,width:100,height:20,content:'old')])]);
    final rebuilt=ExamDocument.fromMap(doc.toMap());final page=rebuilt.pages.single;
    final elements=page.elements.map((e)=>e.id=='q'?ExamElement(id:e.id,type:e.type,x:e.x,y:e.y,width:e.width,height:e.height,content:'new'):e).toList();
    final changed=ExamDocument(id:rebuilt.id,title:rebuilt.title,subject:rebuilt.subject,createdAt:rebuilt.createdAt,pages:[ExamPage(id:page.id,width:page.width,height:page.height,elements:elements)],sheetSettings:rebuilt.sheetSettings,examLanguage:rebuilt.examLanguage,documentType:rebuilt.documentType,testMonth:rebuilt.testMonth);
    final finalDoc=ExamDocument.fromMap(changed.toMap());final kept=finalDoc.pages.single.elements.firstWhere((e)=>e.id=='o').content;
    expect(kept,raw);expect(serializeParsedQuestionContent(parseQuestionContent(kept)),raw);
  });
  test('opaque is not silently converted to plain text',(){const raw='{"__noon_question_payload__":99}';final p=parseQuestionContent(raw);expect(p,isA<OpaqueQuestionPayload>());expect(p,isNot(isA<PlainQuestionText>()));expect(serializeParsedQuestionContent(p),raw);expect(validateQuestionContentForAdmission(raw),isFalse);});
  test('attachment operations are atomic and immutable',(){
    final p=QuestionPayload(text:'q').addAttachment(QuestionAttachmentSlot.top,ta('a'));
    expect(()=>p.addAttachment(QuestionAttachmentSlot.bottom,ta('a')),throwsArgumentError);expect(p.slots[QuestionAttachmentSlot.top]!.length,1);
    expect(()=>p.removeAttachment('missing'),throwsArgumentError);expect(()=>p.moveAttachment('a',QuestionAttachmentSlot.bottom,targetIndex:2),throwsRangeError);expect(p.slots[QuestionAttachmentSlot.bottom],isEmpty);
    expect(()=>p.reorderAttachment(QuestionAttachmentSlot.top,0,2),throwsRangeError);
    final moved=p.moveAttachment('a',QuestionAttachmentSlot.bottom);expect(moved.slots[QuestionAttachmentSlot.top],isEmpty);expect(moved.slots[QuestionAttachmentSlot.bottom]!.single.id,'a');
    expect(moved.removeAttachment('a').slots.values.every((x)=>x.isEmpty),isTrue);
  });
}
