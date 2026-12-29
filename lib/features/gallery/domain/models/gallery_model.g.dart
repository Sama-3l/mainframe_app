// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gallery_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GalleryModel _$GalleryModelFromJson(Map<String, dynamic> json) => GalleryModel(
  id: json['id'] as String,
  ownerId: json['ownerId'] as String,
  type: json['type'] as String,
  originalFilename: json['originalFilename'] as String,
  mimeType: json['mimeType'] as String,
  sizeBytes: (json['sizeBytes'] as num).toInt(),
  capturedAt: json['capturedAt'] == null
      ? null
      : DateTime.parse(json['capturedAt'] as String),
  sortAt: DateTime.parse(json['sortAt'] as String),
  uploadedAt: DateTime.parse(json['uploadedAt'] as String),
  modifiedAt: DateTime.parse(json['modifiedAt'] as String),
  height: (json['height'] as num).toInt(),
  width: (json['width'] as num).toInt(),
  deviceModel: json['deviceModel'] as String,
  deviceOs: json['deviceOs'] as String,
  status: json['status'] as String,
  error: json['error'] as String?,
  deletedAt: json['deletedAt'] as String?,
);

Map<String, dynamic> _$GalleryModelToJson(GalleryModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'ownerId': instance.ownerId,
      'type': instance.type,
      'originalFilename': instance.originalFilename,
      'mimeType': instance.mimeType,
      'sizeBytes': instance.sizeBytes,
      'capturedAt': instance.capturedAt?.toIso8601String(),
      'sortAt': instance.sortAt.toIso8601String(),
      'uploadedAt': instance.uploadedAt.toIso8601String(),
      'modifiedAt': instance.modifiedAt.toIso8601String(),
      'height': instance.height,
      'width': instance.width,
      'deviceModel': instance.deviceModel,
      'deviceOs': instance.deviceOs,
      'status': instance.status,
      'error': instance.error,
      'deletedAt': instance.deletedAt,
    };
