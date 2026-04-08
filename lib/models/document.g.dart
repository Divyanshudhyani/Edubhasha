// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Document _$DocumentFromJson(Map<String, dynamic> json) => Document(
  docId: json['docId'] as String,
  title: json['title'] as String,
  description: json['description'] as String?,
  uploadedAt: DateTime.parse(json['uploadedAt'] as String),
  type: json['type'] as String?,
  size: json['size'] as String?,
  status: json['status'] as String?,
  path: json['path'] as String?,
);

Map<String, dynamic> _$DocumentToJson(Document instance) => <String, dynamic>{
  'docId': instance.docId,
  'title': instance.title,
  'description': instance.description,
  'uploadedAt': instance.uploadedAt.toIso8601String(),
  'type': instance.type,
  'size': instance.size,
  'status': instance.status,
  'path': instance.path,
};

DocumentListResponse _$DocumentListResponseFromJson(
  Map<String, dynamic> json,
) => DocumentListResponse(
  documents: (json['documents'] as List<dynamic>)
      .map((e) => Document.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$DocumentListResponseToJson(
  DocumentListResponse instance,
) => <String, dynamic>{'documents': instance.documents};

UploadResponse _$UploadResponseFromJson(Map<String, dynamic> json) =>
    UploadResponse(
      status: json['status'] as String,
      message: json['message'] as String,
      docId: json['docId'] as String?,
    );

Map<String, dynamic> _$UploadResponseToJson(UploadResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'docId': instance.docId,
    };
