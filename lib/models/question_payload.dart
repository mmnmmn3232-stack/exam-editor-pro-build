import 'dart:convert';
import 'exam_table_data.dart';
import 'matching_question_data.dart';

enum QuestionAttachmentSlot { top, right, left, bottom }
enum QuestionAttachmentKind { table, matching }
enum OpaqueReason { malformedJson, unsupportedVersion, invalidPayload }

class QuestionAttachment {
  QuestionAttachment({required this.id,required this.kind,this.tableData,this.matchingData}){
    if(id.trim().isEmpty)throw ArgumentError.value(id,'id');
    final valid=kind==QuestionAttachmentKind.table?tableData!=null&&matchingData==null:matchingData!=null&&tableData==null;
    if(!valid)throw ArgumentError('Attachment data does not match kind');
  }
  final String id;
  final QuestionAttachmentKind kind;
  final ExamTableData? tableData;
  final MatchingQuestionData? matchingData;
  Map<String,Object?> toMap()=>{'id':id,'kind':kind.name,'data':kind==QuestionAttachmentKind.table?tableData!.toMap():matchingData!.toMap()};
  factory QuestionAttachment.fromMap(Map<String,Object?> map){
    final id=map['id'],kindName=map['kind'],data=map['data'];
    if(id is! String||kindName is! String||data is! Map)throw const FormatException('Invalid attachment');
    final kind=QuestionAttachmentKind.values.firstWhere((x)=>x.name==kindName,orElse:()=>throw FormatException('Unknown attachment kind'));
    final d=Map<String,Object?>.from(data);
    return kind==QuestionAttachmentKind.table?QuestionAttachment(id:id,kind:kind,tableData:ExamTableData.fromMap(d)):QuestionAttachment(id:id,kind:kind,matchingData:MatchingQuestionData.fromMap(d));
  }
}

class QuestionPayload {
  QuestionPayload({required this.text,Map<QuestionAttachmentSlot,List<QuestionAttachment>>? slots})
      : slots=Map.unmodifiable({for(final slot in QuestionAttachmentSlot.values)slot:List<QuestionAttachment>.unmodifiable(slots?[slot]??const <QuestionAttachment>[])}){_validate();}
  static const currentVersion=1;
  static const marker='__noon_question_payload__';
  final String text;
  final Map<QuestionAttachmentSlot,List<QuestionAttachment>> slots;
  void _validate(){
    final ids=<String>{};
    for(final list in slots.values){for(final item in list){if(item.id.trim().isEmpty||!ids.add(item.id))throw ArgumentError('Attachment IDs must be unique and non-empty');QuestionAttachment(id:item.id,kind:item.kind,tableData:item.tableData,matchingData:item.matchingData);}}
  }
  Map<String,Object?> toMap()=>{marker:currentVersion,'text':text,'slots':{for(final slot in QuestionAttachmentSlot.values)slot.name:slots[slot]!.map((x)=>x.toMap()).toList()}};
  String encode()=>jsonEncode(toMap());
  factory QuestionPayload.fromMap(Map<String,Object?> map){
    if(map[marker]!=currentVersion)throw const FormatException('Unsupported payload version');
    final text=map['text'],rawSlots=map['slots'];if(text is! String||rawSlots is! Map)throw const FormatException('Invalid payload');
    if(rawSlots.keys.any((k)=>k is! String||!QuestionAttachmentSlot.values.any((s)=>s.name==k)))throw const FormatException('Unknown slot');
    final slots=<QuestionAttachmentSlot,List<QuestionAttachment>>{};
    for(final slot in QuestionAttachmentSlot.values){final raw=rawSlots[slot.name]??const [];if(raw is! List)throw FormatException('Invalid \${slot.name} slot');slots[slot]=raw.map((x){if(x is! Map)throw const FormatException('Invalid attachment');return QuestionAttachment.fromMap(Map<String,Object?>.from(x));}).toList();}
    return QuestionPayload(text:text,slots:slots);
  }
  List<QuestionAttachment> get _all=>slots.values.expand((x)=>x).toList();
  Map<QuestionAttachmentSlot,List<QuestionAttachment>> _mutable()=>{for(final s in QuestionAttachmentSlot.values)s:List<QuestionAttachment>.from(slots[s]!)};
  QuestionPayload addAttachment(QuestionAttachmentSlot slot,QuestionAttachment attachment){if(_all.any((x)=>x.id==attachment.id))throw ArgumentError('Duplicate attachment ID');final next=_mutable();next[slot]!.add(attachment);return QuestionPayload(text:text,slots:next);}
  QuestionPayload removeAttachment(String id){if(_all.where((x)=>x.id==id).length!=1)throw ArgumentError('Attachment ID not found');final next=_mutable();for(final list in next.values){list.removeWhere((x)=>x.id==id);}return QuestionPayload(text:text,slots:next);}
  QuestionPayload moveAttachment(String id,QuestionAttachmentSlot target,{int? targetIndex}){
    final matches=_all.where((x)=>x.id==id).toList();if(matches.length!=1)throw ArgumentError('Attachment ID not found');
    final next=_mutable();for(final list in next.values){list.removeWhere((x)=>x.id==id);}final list=next[target]!;final index=targetIndex??list.length;if(index<0||index>list.length)throw RangeError.range(index,0,list.length,'targetIndex');list.insert(index,matches.single);return QuestionPayload(text:text,slots:next);
  }
  QuestionPayload reorderAttachment(QuestionAttachmentSlot slot,int oldIndex,int newIndex){
    final source=slots[slot]!;if(oldIndex<0||oldIndex>=source.length||newIndex<0||newIndex>=source.length)throw RangeError('Invalid reorder index');
    final next=_mutable();final item=next[slot]!.removeAt(oldIndex);next[slot]!.insert(newIndex,item);return QuestionPayload(text:text,slots:next);
  }
}

sealed class ParsedQuestionContent { const ParsedQuestionContent(); }
final class PlainQuestionText extends ParsedQuestionContent { const PlainQuestionText(this.text); final String text; }
final class StructuredQuestionPayload extends ParsedQuestionContent { const StructuredQuestionPayload(this.payload); final QuestionPayload payload; }
final class OpaqueQuestionPayload extends ParsedQuestionContent { const OpaqueQuestionPayload(this.rawContent,this.reason); final String rawContent; final OpaqueReason reason; }

ParsedQuestionContent parseQuestionContent(String raw){
  if(!raw.startsWith('{')||!raw.contains(QuestionPayload.marker))return PlainQuestionText(raw);
  Object? decoded;try{decoded=jsonDecode(raw);}catch(_){return OpaqueQuestionPayload(raw,OpaqueReason.malformedJson);}
  if(decoded is! Map||!decoded.containsKey(QuestionPayload.marker))return PlainQuestionText(raw);
  if(decoded[QuestionPayload.marker]!=QuestionPayload.currentVersion)return OpaqueQuestionPayload(raw,OpaqueReason.unsupportedVersion);
  try{return StructuredQuestionPayload(QuestionPayload.fromMap(Map<String,Object?>.from(decoded)));}catch(_){return OpaqueQuestionPayload(raw,OpaqueReason.invalidPayload);}
}
String serializeParsedQuestionContent(ParsedQuestionContent parsed)=>switch(parsed){PlainQuestionText(:final text)=>text,StructuredQuestionPayload(:final payload)=>payload.encode(),OpaqueQuestionPayload(:final rawContent)=>rawContent};
bool validateQuestionContentForAdmission(String raw){
  final parsed=parseQuestionContent(raw);
  return switch(parsed){OpaqueQuestionPayload()=>false,PlainQuestionText()=>true,StructuredQuestionPayload(:final payload)=>_valid(payload)};
}
bool _valid(QuestionPayload payload){try{QuestionPayload(text:payload.text,slots:payload.slots);return true;}catch(_){return false;}}
