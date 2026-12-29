// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'complete_upload_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompleteUploadResponseModel _$CompleteUploadResponseModelFromJson(
  Map<String, dynamic> json,
) => CompleteUploadResponseModel(
  status: json['status'] as String,
  mediaItem: GalleryModel.fromJson(json['mediaItem'] as Map<String, dynamic>),
  sha256: json['sha256'] as String,
  size: (json['size'] as num).toInt(),
);

Map<String, dynamic> _$CompleteUploadResponseModelToJson(
  CompleteUploadResponseModel instance,
) => <String, dynamic>{
  'mediaItem': instance.mediaItem,
  'status': instance.status,
  'sha256': instance.sha256,
  'size': instance.size,
};
