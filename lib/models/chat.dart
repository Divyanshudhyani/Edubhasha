import 'package:json_annotation/json_annotation.dart';

part 'chat.g.dart';

enum MessageType {
  @JsonValue('user')
  user,
  @JsonValue('bot')
  bot,
  @JsonValue('system')
  system,
  @JsonValue('error')
  error,
}

@JsonSerializable()
class Message {
  final String id;
  final MessageType type;
  final String content;
  final DateTime timestamp;
  final List<String>? sources;

  Message({
    required this.id,
    required this.type,
    required this.content,
    required this.timestamp,
    this.sources,
  });

  factory Message.fromJson(Map<String, dynamic> json) => _$MessageFromJson(json);
  Map<String, dynamic> toJson() => _$MessageToJson(this);
}

@JsonSerializable()
class ChatResponse {
  final String status;
  final List<ChatAnswer>? answer;
  final List<ChatSource>? sources;
  final String? message;

  ChatResponse({
    required this.status,
    this.answer,
    this.sources,
    this.message,
  });

  factory ChatResponse.fromJson(Map<String, dynamic> json) => _$ChatResponseFromJson(json);
  Map<String, dynamic> toJson() => _$ChatResponseToJson(this);
}

@JsonSerializable()
class ChatAnswer {
  final String name;
  final String description;
  final List<ChatSource>? sources;

  ChatAnswer({
    required this.name,
    required this.description,
    this.sources,
  });

  factory ChatAnswer.fromJson(Map<String, dynamic> json) => _$ChatAnswerFromJson(json);
  Map<String, dynamic> toJson() => _$ChatAnswerToJson(this);
}

@JsonSerializable()
class ChatSource {
  @JsonKey(name: 'file_name')
  final String fileName;
  @JsonKey(name: 'page_no')
  final int pageNo;

  ChatSource({
    required this.fileName,
    required this.pageNo,
  });

  factory ChatSource.fromJson(Map<String, dynamic> json) => _$ChatSourceFromJson(json);
  Map<String, dynamic> toJson() => _$ChatSourceToJson(this);
}

@JsonSerializable()
class QueryRequest {
  final String query;
  @JsonKey(name: 'doc_id')
  final List<String> docId;

  QueryRequest({
    required this.query,
    required this.docId,
  });

  factory QueryRequest.fromJson(Map<String, dynamic> json) => _$QueryRequestFromJson(json);
  Map<String, dynamic> toJson() => _$QueryRequestToJson(this);
}

