// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'start_upload_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StartUploadResponseModel _$StartUploadResponseModelFromJson(
  Map<String, dynamic> json,
) => StartUploadResponseModel(
  alreadyExists: json['alreadyExists'] as bool,
  uploadId: json['uploadId'] as String,
  chunkSize: (json['chunkSize'] as num).toInt(),
  chunkCount: (json['chunkCount'] as num).toInt(),
  expiresAt: json['expiresAt'] as String,
  status: json['status'] as String,
);

Map<String, dynamic> _$StartUploadResponseModelToJson(
  StartUploadResponseModel instance,
) => <String, dynamic>{
  'alreadyExists': instance.alreadyExists,
  'uploadId': instance.uploadId,
  'chunkSize': instance.chunkSize,
  'chunkCount': instance.chunkCount,
  'expiresAt': instance.expiresAt,
  'status': instance.status,
};
