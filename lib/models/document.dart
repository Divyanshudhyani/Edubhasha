import 'package:json_annotation/json_annotation.dart';

part 'document.g.dart';

@JsonSerializable()
class Document {
  final String docId;
  final String title;
  final String? description;
  final DateTime uploadedAt;
  final String? type;
  final String? size;
  final String? status;
  final String? path;

  Document({
    required this.docId,
    required this.title,
    this.description,
    required this.uploadedAt,
    this.type,
    this.size,
    this.status,
    this.path,
  });

  factory Document.fromJson(Map<String, dynamic> json) => _$DocumentFromJson(json);
  Map<String, dynamic> toJson() => _$DocumentToJson(this);
}

@JsonSerializable()
class DocumentListResponse {
  final List<Document> documents;

  DocumentListResponse({
    required this.documents,
  });

  factory DocumentListResponse.fromJson(Map<String, dynamic> json) => _$DocumentListResponseFromJson(json);
  Map<String, dynamic> toJson() => _$DocumentListResponseToJson(this);
}

@JsonSerializable()
class UploadResponse {
  final String status;
  final String message;
  final String? docId;

  UploadResponse({
    required this.status,
    required this.message,
    this.docId,
  });

  factory UploadResponse.fromJson(Map<String, dynamic> json) => _$UploadResponseFromJson(json);
  Map<String, dynamic> toJson() => _$UploadResponseToJson(this);
}

