import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/models/exam_table_data.dart';
import 'package:professional_exam_editor/models/matching_question_data.dart';
import 'package:professional_exam_editor/models/question_layout_plan.dart';
import 'package:professional_exam_editor/models/question_payload.dart';
void main(){
  const c=PageContentConstraints(contentWidth:600,fullPageUsableHeight:700,verticalGap:8,sideGap:6,minCenterWidth:120,attachmentGap:4,cellPadding:4,borderWidth:1);
  ({double width,double height}) measure(String text,double maxWidth,double fontSize,{required bool isBold,required bool isItalic}){final w=(text.length*fontSize*(isBold?0.65:0.55)).clamp(1.0,maxWidth).toDouble();return(width:w,height:(text.length*fontSize*0.5/maxWidth).ceil()*fontSize+10);}
  QuestionAttachment table(String id)=>QuestionAttachment(id:id,kind:QuestionAttachmentKind.table,tableData:ExamTableData(columns:2,rows:1,hasHeaderRow:true,cells:const [['short','short']]));
  QuestionAttachment match(String id)=>QuestionAttachment(id:id,kind:QuestionAttachmentKind.matching,matchingData:MatchingQuestionData(headerA:'A',headerB:'B',itemsA:const ['one','two'],itemsB:const ['uno']));
  test('allocates width with no side, right, left and both sides',(){
    QuestionLayoutResult run(QuestionPayload p)=>QuestionLayoutPlan.calculate(payload:p,constraints:c,remainingHeight:700,fontSize:12,measureText:measure);
    expect((run(QuestionPayload(text:'q')) as QuestionLayoutSuccess).plan.centerWidth,600);
    final r=(run(QuestionPayload(text:'q').addAttachment(QuestionAttachmentSlot.right,table('r'))) as QuestionLayoutSuccess).plan;expect(r.rightWidth,greaterThan(0));expect(r.centerWidth,greaterThanOrEqualTo(c.minCenterWidth));
    final l=(run(QuestionPayload(text:'q').addAttachment(QuestionAttachmentSlot.left,table('l'))) as QuestionLayoutSuccess).plan;expect(l.leftWidth,greaterThan(0));
    final both=(run(QuestionPayload(text:'q').addAttachment(QuestionAttachmentSlot.right,table('r')).addAttachment(QuestionAttachmentSlot.left,table('l'))) as QuestionLayoutSuccess).plan;expect(both.rightWidth,greaterThan(0));expect(both.leftWidth,greaterThan(0));expect(both.centerWidth,greaterThanOrEqualTo(c.minCenterWidth));
  });
  test('rejects a wide side table when minimum center cannot be preserved',(){
    const narrow=PageContentConstraints(contentWidth:180,fullPageUsableHeight:700,verticalGap:8,sideGap:6,minCenterWidth:120,attachmentGap:4,cellPadding:4,borderWidth:1);
    final p=QuestionPayload(text:'q').addAttachment(QuestionAttachmentSlot.right,QuestionAttachment(id:'wide',kind:QuestionAttachmentKind.table,tableData:ExamTableData(columns:5,rows:1,hasHeaderRow:true,cells:const [['a','b','c','d','e']])));
    expect(QuestionLayoutPlan.calculate(payload:p,constraints:narrow,remainingHeight:700,fontSize:12,measureText:measure).status,LayoutFitStatus.sideWidthExceeded);
  });
  test('plans table and matching attachments and calculates total height',(){
    final p=QuestionPayload(text:'q').addAttachment(QuestionAttachmentSlot.top,table('t')).addAttachment(QuestionAttachmentSlot.bottom,match('m'));
    final plan=(QuestionLayoutPlan.calculate(payload:p,constraints:c,remainingHeight:700,fontSize:12,measureText:measure) as QuestionLayoutSuccess).plan;
    expect(plan.attachmentPlans.length,2);expect(plan.topHeight,greaterThan(0));expect(plan.bottomHeight,greaterThan(0));expect(plan.totalHeight,greaterThan(0));
  });
  test('returns current page, next page or full-page overflow',(){
    QuestionLayoutResult run(double remain,double full)=>QuestionLayoutPlan.calculate(payload:QuestionPayload(text:'question'),constraints:PageContentConstraints(contentWidth:600,fullPageUsableHeight:full,verticalGap:8,sideGap:6,minCenterWidth:120,attachmentGap:4,cellPadding:4,borderWidth:1),remainingHeight:remain,fontSize:12,measureText:measure);
    expect(run(1000,700).status,LayoutFitStatus.fitsCurrentPage);expect(run(1,700).status,LayoutFitStatus.moveToNextPage);expect(run(1,10).status,LayoutFitStatus.exceedsFullPage);
  });
  test('pure model files do not import Flutter UI libraries',(){
    for(final path in ['lib/models/exam_table_data.dart','lib/models/question_payload.dart','lib/models/matching_question_data.dart','lib/models/question_layout_plan.dart']){
      final source=File(path).readAsStringSync();expect(source,isNot(contains('package:flutter/material.dart')));expect(source,isNot(contains('package:flutter/widgets.dart')));expect(source,isNot(contains('package:flutter/painting.dart')));
    }
  });
}
