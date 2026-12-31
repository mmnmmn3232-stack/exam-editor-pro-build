import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/models/exam_table_data.dart';
void main(){
  ExamTableData sample()=>ExamTableData(columns:2,rows:2,hasHeaderRow:true,cells:const [['A','B'],['1','2']]);
  test('round trip and immutable cells',(){final x=sample();expect(ExamTableData.tryDecode(x.encode())!.toMap(),x.toMap());expect(()=>x.cells[0][0]='z',throwsUnsupportedError);});
  test('rejects invalid dimensions, cells and direction',(){
    expect(()=>ExamTableData(columns:1,rows:1,hasHeaderRow:false,cells:const [['x']]),throwsArgumentError);
    expect(()=>ExamTableData(columns:6,rows:1,hasHeaderRow:false,cells:const [['a','b','c','d','e','f']]),throwsArgumentError);
    expect(()=>ExamTableData(columns:2,rows:0,hasHeaderRow:false,cells:const []),throwsArgumentError);
    expect(()=>ExamTableData(columns:2,rows:2,hasHeaderRow:false,cells:const [['a','b']]),throwsArgumentError);
    expect(()=>ExamTableData(columns:2,rows:1,hasHeaderRow:false,cells:const [['a','b']],textDirection:'auto'),throwsArgumentError);
  });
  test('copyWith validates and preserves original',(){final y=sample().copyWith(textDirection:'ltr',cells:const [['C','D'],['3','4']]);expect(y.textDirection,'ltr');expect(y.cells.first,['C','D']);expect(sample().textDirection,'rtl');});
}
