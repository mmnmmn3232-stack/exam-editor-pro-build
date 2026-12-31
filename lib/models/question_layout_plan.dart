import 'exam_table_data.dart';
import 'matching_question_data.dart';
import 'question_payload.dart';

typedef TextMeasureCallback = ({double width,double height}) Function(String text,double maxWidth,double fontSize,{required bool isBold,required bool isItalic});

class PageContentConstraints {
  const PageContentConstraints({required this.contentWidth,required this.fullPageUsableHeight,required this.verticalGap,required this.sideGap,required this.minCenterWidth,required this.attachmentGap,required this.cellPadding,required this.borderWidth});
  final double contentWidth,fullPageUsableHeight,verticalGap,sideGap,minCenterWidth,attachmentGap,cellPadding,borderWidth;
}
enum LayoutFitStatus { fitsCurrentPage,moveToNextPage,exceedsFullPage,sideWidthExceeded }
sealed class QuestionLayoutResult { const QuestionLayoutResult(this.status); final LayoutFitStatus status; }
final class QuestionLayoutSuccess extends QuestionLayoutResult { const QuestionLayoutSuccess(super.status,this.plan); final QuestionLayoutPlan plan; }
final class QuestionLayoutFailure extends QuestionLayoutResult { const QuestionLayoutFailure(super.status); }
class TableLayoutPlan {
  const TableLayoutPlan({required this.columnWidths,required this.rowHeights,required this.totalWidth,required this.totalHeight});
  final List<double> columnWidths,rowHeights;final double totalWidth,totalHeight;
}
class MatchingLayoutPlan {
  const MatchingLayoutPlan({required this.headerHeight,required this.colAWidth,required this.colBWidth,required this.rowHeights,required this.totalWidth,required this.totalHeight});
  final double headerHeight,colAWidth,colBWidth,totalWidth,totalHeight;final List<double> rowHeights;
}
class AttachmentLayoutPlan {
  const AttachmentLayoutPlan({required this.id,required this.slot,required this.width,required this.height,this.tablePlan,this.matchingPlan});
  final String id;final QuestionAttachmentSlot slot;final double width,height;final TableLayoutPlan? tablePlan;final MatchingLayoutPlan? matchingPlan;
}
class QuestionLayoutPlan {
  const QuestionLayoutPlan({required this.topHeight,required this.rightWidth,required this.centerWidth,required this.leftWidth,required this.middleHeight,required this.bottomHeight,required this.totalHeight,required this.attachmentPlans});
  final double topHeight,rightWidth,centerWidth,leftWidth,middleHeight,bottomHeight,totalHeight;
  final List<AttachmentLayoutPlan> attachmentPlans;

  static QuestionLayoutResult calculate({required QuestionPayload payload,required PageContentConstraints constraints,required double remainingHeight,required double fontSize,required TextMeasureCallback measureText}){
    if(constraints.contentWidth<=0||constraints.fullPageUsableHeight<=0||constraints.minCenterWidth<=0||remainingHeight<0||fontSize<=0)throw ArgumentError('Invalid layout constraints');
    final bySlot=<QuestionAttachmentSlot,List<AttachmentLayoutPlan>>{for(final s in QuestionAttachmentSlot.values)s:[]};
    double preferred(QuestionAttachment a){
      var max=0.0;final strings=a.kind==QuestionAttachmentKind.table?a.tableData!.cells.expand((r)=>r).toList():[a.matchingData!.headerA,a.matchingData!.headerB,...a.matchingData!.itemsA,...a.matchingData!.itemsB];
      for(final text in strings){final m=measureText(text,constraints.contentWidth,fontSize,isBold:false,isItalic:false);if(m.width>max)max=m.width;}
      final factor=a.kind==QuestionAttachmentKind.table?a.tableData!.columns:2;
      return (max*factor+constraints.cellPadding*factor*2+constraints.borderWidth*(factor+1)).clamp(constraints.minCenterWidth,constraints.contentWidth).toDouble();
    }
    for(final slot in QuestionAttachmentSlot.values){
      for(final a in payload.slots[slot]!){
        final width=preferred(a);
        final table=a.kind==QuestionAttachmentKind.table?_table(a.tableData!,width,constraints,fontSize,measureText):null;
        final match=a.kind==QuestionAttachmentKind.matching?_matching(a.matchingData!,width,constraints,fontSize,measureText):null;
        bySlot[slot]!.add(AttachmentLayoutPlan(id:a.id,slot:slot,width:width,height:table?.totalHeight??match!.totalHeight,tablePlan:table,matchingPlan:match));
      }
    }
    double stack(List<AttachmentLayoutPlan> list)=>list.fold<double>(0,(v,x)=>v+x.height)+(list.length>1?(list.length-1)*constraints.attachmentGap:0);
    final topH=stack(bySlot[QuestionAttachmentSlot.top]!);final bottomH=stack(bySlot[QuestionAttachmentSlot.bottom]!);
    final right=bySlot[QuestionAttachmentSlot.right]!,left=bySlot[QuestionAttachmentSlot.left]!;
    final rightMin=right.isEmpty?0.0:right.length*constraints.minCenterWidth+(right.length-1)*constraints.attachmentGap;
    final leftMin=left.isEmpty?0.0:left.length*constraints.minCenterWidth+(left.length-1)*constraints.attachmentGap;
    final rightPref=right.fold<double>(0,(v,x)=>v+x.width)+(right.length>1?(right.length-1)*constraints.attachmentGap:0);
    final leftPref=left.fold<double>(0,(v,x)=>v+x.width)+(left.length>1?(left.length-1)*constraints.attachmentGap:0);
    final gapR=right.isEmpty?0.0:constraints.sideGap;final gapL=left.isEmpty?0.0:constraints.sideGap;
    final budget=constraints.contentWidth-constraints.minCenterWidth-gapR-gapL;
    if(budget+1e-9<rightMin+leftMin)return const QuestionLayoutFailure(LayoutFitStatus.sideWidthExceeded);
    var rw=rightPref, lw=leftPref;final pref=rw+lw;
    if(pref>budget){final er=(rightPref-rightMin).clamp(0.0,double.infinity).toDouble();final el=(leftPref-leftMin).clamp(0.0,double.infinity).toDouble();final total=er+el;final extra=budget-rightMin-leftMin;rw=rightMin+(total==0?0:extra*er/total);lw=leftMin+(total==0?0:extra*el/total);}
    final center=constraints.contentWidth-gapR-gapL-rw-lw;
    if(center+1e-9<constraints.minCenterWidth)return const QuestionLayoutFailure(LayoutFitStatus.sideWidthExceeded);
    final middle=measureText(payload.text,center,fontSize,isBold:false,isItalic:false).height;
    final sideH=[...right,...left].fold<double>(0,(v,x)=>v>x.height?v:x.height);
    final middleH=middle>sideH?middle:sideH;
    final totalH=topH+(topH>0?constraints.verticalGap:0)+middleH+(bottomH>0?constraints.verticalGap:0)+bottomH;
    final plan=QuestionLayoutPlan(topHeight:topH,rightWidth:rw,centerWidth:center,leftWidth:lw,middleHeight:middleH,bottomHeight:bottomH,totalHeight:totalH,attachmentPlans:List.unmodifiable([...bySlot.values.expand((x)=>x)]));
    final status=totalH<=remainingHeight?LayoutFitStatus.fitsCurrentPage:totalH<=constraints.fullPageUsableHeight?LayoutFitStatus.moveToNextPage:LayoutFitStatus.exceedsFullPage;
    return QuestionLayoutSuccess(status,plan);
  }
}
TableLayoutPlan _table(ExamTableData t,double width,PageContentConstraints c,double font,TextMeasureCallback measure){
  final cw=(width-c.cellPadding*2*t.columns-c.borderWidth*(t.columns+1))/t.columns;final heights=<double>[];
  for(var r=0;r<t.rows;r++){var h=0.0;for(final cell in t.cells[r]){final m=measure(cell,cw,font,isBold:t.hasHeaderRow&&r==0,isItalic:false);if(m.height>h)h=m.height;}heights.add(h+c.cellPadding*2+c.borderWidth);}
  return TableLayoutPlan(columnWidths:List.filled(t.columns,cw),rowHeights:heights,totalWidth:width,totalHeight:heights.fold<double>(c.borderWidth,(a,b)=>a+b));
}
MatchingLayoutPlan _matching(MatchingQuestionData d,double width,PageContentConstraints c,double font,TextMeasureCallback measure){
  final cw=(width-c.borderWidth*3-c.cellPadding*4)/2;final ha=measure(d.headerA,cw,font,isBold:true,isItalic:false).height;final hb=measure(d.headerB,cw,font,isBold:true,isItalic:false).height;final hh=(ha>hb?ha:hb)+c.cellPadding*2+c.borderWidth;final count=d.itemsA.length>d.itemsB.length?d.itemsA.length:d.itemsB.length;final rows=<double>[];
  for(var i=0;i<count;i++){final a=i<d.itemsA.length?measure(d.itemsA[i],cw,font,isBold:false,isItalic:false).height:0.0;final b=i<d.itemsB.length?measure(d.itemsB[i],cw,font,isBold:false,isItalic:false).height:0.0;rows.add((a>b?a:b)+c.cellPadding*2+c.borderWidth);}
  return MatchingLayoutPlan(headerHeight:hh,colAWidth:cw,colBWidth:cw,rowHeights:rows,totalWidth:width,totalHeight:hh+rows.fold<double>(c.borderWidth,(a,b)=>a+b));
}
