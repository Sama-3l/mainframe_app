import 'package:json_annotation/json_annotation.dart';
import 'package:mainframe_app/features/gallery/domain/models/gallery_model.dart';
import 'package:mainframe_app/features/upload/domain/entities/complete_upload_response_entity.dart';

part 'complete_upload_model.g.dart';

@JsonSerializable()
class CompleteUploadResponseModel {
  final GalleryModel mediaItem;
  final String status;
  final String sha256;
  final int size;

  CompleteUploadResponseModel({
    required this.status,
    required this.mediaItem,
    required this.sha256,
    required this.size,
  });

  factory CompleteUploadResponseModel.fromEntity(
    CompleteUploadResponseEntity entity,
  ) {
    return CompleteUploadResponseModel(
      status: entity.status,
      mediaItem: GalleryModel.fromEntity(entity.mediaItem),
      sha256: entity.sha256,
      size: entity.size,
    );
  }

  CompleteUploadResponseEntity toEntity() {
    return CompleteUploadResponseEntity(
      mediaItem: mediaItem.toEntity(),
      status: status,
      sha256: sha256,
      size: size,
    );
  }

  factory CompleteUploadResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CompleteUploadResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$CompleteUploadResponseModelToJson(this);
}
