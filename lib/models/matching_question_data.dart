import 'dart:convert';

enum MatchingNumbering { digit, arabicLetter, latinLetter }

class MatchingQuestionData {
  MatchingQuestionData({this.version=1,required this.headerA,required this.headerB,required List<String> itemsA,required List<String> itemsB,this.numberingA=MatchingNumbering.digit,this.numberingB=MatchingNumbering.arabicLetter})
      : itemsA=List.unmodifiable(itemsA),itemsB=List.unmodifiable(itemsB){_validate();}
  static const currentVersion=1;
  final int version;
  final String headerA,headerB;
  final List<String> itemsA,itemsB;
  final MatchingNumbering numberingA,numberingB;
  void _validate(){if(version!=currentVersion)throw ArgumentError.value(version,'version');if(itemsA.any((x)=>x.trim().isEmpty)||itemsB.any((x)=>x.trim().isEmpty))throw ArgumentError('Matching items cannot be blank');}
  String labelForIndex(int index,{required bool columnA}){
    if(index<0)throw RangeError.index(index,columnA?itemsA:itemsB);
    switch(columnA?numberingA:numberingB){
      case MatchingNumbering.digit:return '\${index+1}';
      case MatchingNumbering.arabicLetter:
        const letters=['أ','ب','ج','د','هـ','و','ز','ح','ط','ي','ك','ل','م','ن','س','ع','ف','ص','ق','ر','ش','ت','ث','خ','ذ','ض','ظ','غ'];
        return index<letters.length?letters[index]:'\${letters[index%letters.length]}\${index~/letters.length+1}';
      case MatchingNumbering.latinLetter:
        var n=index+1;var out='';while(n>0){n--;out=String.fromCharCode(97+n%26)+out;n~/=26;}return out;
    }
  }
  Map<String,Object?> toMap()=>{'version':version,'header_a':headerA,'header_b':headerB,'items_a':itemsA,'items_b':itemsB,'numbering_a':numberingA.name,'numbering_b':numberingB.name};
  factory MatchingQuestionData.fromMap(Map<String,Object?> map){
    final v=map['version'],a=map['header_a'],b=map['header_b'],ia=map['items_a'],ib=map['items_b'],na=map['numbering_a'],nb=map['numbering_b'];
    if(v is! int||a is! String||b is! String||ia is! List||ib is! List||ia.any((x)=>x is! String)||ib.any((x)=>x is! String)||na is! String||nb is! String)throw const FormatException('Invalid matching data');
    MatchingNumbering parse(String name)=>MatchingNumbering.values.firstWhere((x)=>x.name==name,orElse:()=>throw FormatException('Unknown numbering $name'));
    return MatchingQuestionData(version:v,headerA:a,headerB:b,itemsA:ia.cast<String>(),itemsB:ib.cast<String>(),numberingA:parse(na),numberingB:parse(nb));
  }
  String encode()=>jsonEncode(toMap());
  static MatchingQuestionData? tryDecode(String raw){try{final x=jsonDecode(raw);return x is Map?MatchingQuestionData.fromMap(Map<String,Object?>.from(x)):null;}catch(_){return null;}}
  MatchingQuestionData copyWith({String? headerA,String? headerB,List<String>? itemsA,List<String>? itemsB,MatchingNumbering? numberingA,MatchingNumbering? numberingB})=>MatchingQuestionData(version:version,headerA:headerA??this.headerA,headerB:headerB??this.headerB,itemsA:itemsA??this.itemsA,itemsB:itemsB??this.itemsB,numberingA:numberingA??this.numberingA,numberingB:numberingB??this.numberingB);
}
