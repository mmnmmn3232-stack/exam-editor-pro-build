import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/models/exam_table_data.dart';
void main(){
  ExamTableData sample()=>ExamTableData(columns:2,rows:2,hasHeaderRow:true,cells:const [['A','B'],['1','2']]);
  test('round trip and immutable cells',(){final x=sample();expect(ExamTableData.tryDecode(x.encode())!.toMap(),x.toMap());expect(()=>x.cells[0][0]='z',throwsUnsupportedError);expect(()=>x.cellAlignments[0][0]='center',throwsUnsupportedError);});
  test('rejects invalid dimensions, cells, direction and alignments',(){
    expect(()=>ExamTableData(columns:1,rows:1,hasHeaderRow:false,cells:const [['x']]),throwsArgumentError);
    expect(()=>ExamTableData(columns:6,rows:1,hasHeaderRow:false,cells:const [['a','b','c','d','e','f']]),throwsArgumentError);
    expect(()=>ExamTableData(columns:2,rows:0,hasHeaderRow:false,cells:const []),throwsArgumentError);
    expect(()=>ExamTableData(columns:2,rows:2,hasHeaderRow:false,cells:const [['a','b']]),throwsArgumentError);
    expect(()=>ExamTableData(columns:2,rows:1,hasHeaderRow:false,cells:const [['a','b']],textDirection:'auto'),throwsArgumentError);
    expect(()=>ExamTableData(columns:2,rows:1,hasHeaderRow:false,cells:const [['a','b']],cellAlignments:const [['justify',null]]),throwsArgumentError);
    expect(()=>ExamTableData(columns:2,rows:2,hasHeaderRow:false,cells:const [['a','b'],['1','2']],cellAlignments:const [['center',null]]),throwsArgumentError);
  });
  test('copyWith validates and preserves original',(){final y=sample().copyWith(textDirection:'ltr',cells:const [['C','D'],['3','4']],cellAlignments:const [['center','left'],[null,'right']]);expect(y.textDirection,'ltr');expect(y.cells.first,['C','D']);expect(y.cellAlignments,const [['center','left'],[null,'right']]);expect(sample().textDirection,'rtl');expect(sample().cellAlignments,const [[null,null],[null,null]]);});
  test('round trips cell_alignments and decodes legacy payload without it',(){
    final aligned=sample().copyWith(cellAlignments:const [['right','center'],['left',null]]);
    final decoded=ExamTableData.tryDecode(aligned.encode());
    expect(decoded,isNotNull);
    expect(decoded!.version,1);
    expect(decoded.cellAlignments,const [['right','center'],['left',null]]);
    final legacy=ExamTableData.tryDecode('{"version":1,"columns":2,"rows":2,"has_header_row":true,"cells":[["A","B"],["1","2"]],"text_direction":"rtl"}');
    expect(legacy,isNotNull);
    expect(legacy!.version,1);
    expect(legacy.cellAlignments,const [[null,null],[null,null]]);
  });
}
