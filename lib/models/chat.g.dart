// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Message _$MessageFromJson(Map<String, dynamic> json) => Message(
  id: json['id'] as String,
  type: $enumDecode(_$MessageTypeEnumMap, json['type']),
  content: json['content'] as String,
  timestamp: DateTime.parse(json['timestamp'] as String),
  sources: (json['sources'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$MessageToJson(Message instance) => <String, dynamic>{
  'id': instance.id,
  'type': _$MessageTypeEnumMap[instance.type]!,
  'content': instance.content,
  'timestamp': instance.timestamp.toIso8601String(),
  'sources': instance.sources,
};

const _$MessageTypeEnumMap = {
  MessageType.user: 'user',
  MessageType.bot: 'bot',
  MessageType.system: 'system',
  MessageType.error: 'error',
};

ChatResponse _$ChatResponseFromJson(Map<String, dynamic> json) => ChatResponse(
  status: json['status'] as String,
  answer: (json['answer'] as List<dynamic>?)
      ?.map((e) => ChatAnswer.fromJson(e as Map<String, dynamic>))
      .toList(),
  sources: (json['sources'] as List<dynamic>?)
      ?.map((e) => ChatSource.fromJson(e as Map<String, dynamic>))
      .toList(),
  message: json['message'] as String?,
);

Map<String, dynamic> _$ChatResponseToJson(ChatResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'answer': instance.answer,
      'sources': instance.sources,
      'message': instance.message,
    };

ChatAnswer _$ChatAnswerFromJson(Map<String, dynamic> json) => ChatAnswer(
  name: json['name'] as String,
  description: json['description'] as String,
  sources: (json['sources'] as List<dynamic>?)
      ?.map((e) => ChatSource.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ChatAnswerToJson(ChatAnswer instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'sources': instance.sources,
    };

ChatSource _$ChatSourceFromJson(Map<String, dynamic> json) => ChatSource(
  fileName: json['file_name'] as String,
  pageNo: (json['page_no'] as num).toInt(),
);

Map<String, dynamic> _$ChatSourceToJson(ChatSource instance) =>
    <String, dynamic>{
      'file_name': instance.fileName,
      'page_no': instance.pageNo,
    };

QueryRequest _$QueryRequestFromJson(Map<String, dynamic> json) => QueryRequest(
  query: json['query'] as String,
  docId: (json['doc_id'] as List<dynamic>).map((e) => e as String).toList(),
);

Map<String, dynamic> _$QueryRequestToJson(QueryRequest instance) =>
    <String, dynamic>{'query': instance.query, 'doc_id': instance.docId};
