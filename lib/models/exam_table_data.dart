import 'dart:convert';

class ExamTableData {
  ExamTableData({this.version=1,required this.columns,required this.rows,required this.hasHeaderRow,required List<List<String>> cells,this.textDirection='rtl'})
      : cells=List.unmodifiable(cells.map((row)=>List<String>.unmodifiable(row))) { _validate(); }
  static const currentVersion=1;
  final int version,columns,rows;
  final bool hasHeaderRow;
  final List<List<String>> cells;
  final String textDirection;
  void _validate(){
    if(version!=currentVersion) throw ArgumentError.value(version,'version');
    if(columns<2||columns>5) throw ArgumentError.value(columns,'columns');
    if(rows<1) throw ArgumentError.value(rows,'rows');
    if(cells.length!=rows||cells.any((r)=>r.length!=columns)) throw ArgumentError('cells must match rows × columns');
    if(textDirection!='rtl'&&textDirection!='ltr') throw ArgumentError.value(textDirection,'textDirection');
  }
  Map<String,Object?> toMap()=>{'version':version,'columns':columns,'rows':rows,'has_header_row':hasHeaderRow,'cells':cells.map((r)=>List<String>.from(r)).toList(),'text_direction':textDirection};
  factory ExamTableData.fromMap(Map<String,Object?> map){
    final c=map['cells'],v=map['version'],co=map['columns'],r=map['rows'],h=map['has_header_row'],d=map['text_direction'];
    if(c is! List||v is! int||co is! int||r is! int||h is! bool||d is! String) throw const FormatException('Invalid table fields');
    final cells=<List<String>>[];
    for(final row in c){if(row is! List||row.any((x)=>x is! String)) throw const FormatException('Invalid table row');cells.add(row.cast<String>());}
    return ExamTableData(version:v,columns:co,rows:r,hasHeaderRow:h,cells:cells,textDirection:d);
  }
  String encode()=>jsonEncode(toMap());
  static ExamTableData? tryDecode(String raw){try{final x=jsonDecode(raw);return x is Map?ExamTableData.fromMap(Map<String,Object?>.from(x)):null;}catch(_){return null;}}
  ExamTableData copyWith({int? version,int? columns,int? rows,bool? hasHeaderRow,List<List<String>>? cells,String? textDirection})=>ExamTableData(version:version??this.version,columns:columns??this.columns,rows:rows??this.rows,hasHeaderRow:hasHeaderRow??this.hasHeaderRow,cells:cells??this.cells,textDirection:textDirection??this.textDirection);
}
