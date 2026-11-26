// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chunk_upload_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChunkUploadResponseModel _$ChunkUploadResponseModelFromJson(
  Map<String, dynamic> json,
) => ChunkUploadResponseModel(
  index: (json['index'] as num).toInt(),
  size: (json['size'] as num).toInt(),
  sha256: json['sha256'] as String,
);

Map<String, dynamic> _$ChunkUploadResponseModelToJson(
  ChunkUploadResponseModel instance,
) => <String, dynamic>{
  'index': instance.index,
  'size': instance.size,
  'sha256': instance.sha256,
};
