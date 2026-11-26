import 'package:json_annotation/json_annotation.dart';
import 'package:mainframe_app/features/upload/domain/entities/chunk_upload_response_entity.dart';

part 'chunk_upload_response_model.g.dart';

@JsonSerializable()
class ChunkUploadResponseModel {
  final int index;
  final int size;
  final String sha256;

  ChunkUploadResponseModel({
    required this.index,
    required this.size,
    required this.sha256,
  });

  factory ChunkUploadResponseModel.fromEntity(
    ChunkUploadResponseEntity entity,
  ) {
    return ChunkUploadResponseModel(
      index: entity.index,
      size: entity.size,
      sha256: entity.sha256,
    );
  }

  ChunkUploadResponseEntity toEntity() {
    return ChunkUploadResponseEntity(index: index, size: size, sha256: sha256);
  }

  factory ChunkUploadResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ChunkUploadResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChunkUploadResponseModelToJson(this);
}
