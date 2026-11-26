import 'package:json_annotation/json_annotation.dart';
import 'package:mainframe_app/features/upload/domain/entities/complete_upload_response_entity.dart';

part 'complete_upload_model.g.dart';

@JsonSerializable()
class CompleteUploadResponseModel {
  final String mediaId;
  final String status;
  final String sha256;
  final int size;

  CompleteUploadResponseModel({
    required this.mediaId,
    required this.status,
    required this.sha256,
    required this.size,
  });

  factory CompleteUploadResponseModel.fromEntity(
    CompleteUploadResponseEntity entity,
  ) {
    return CompleteUploadResponseModel(
      mediaId: entity.mediaId,
      status: entity.status,
      sha256: entity.sha256,
      size: entity.size,
    );
  }

  CompleteUploadResponseEntity toEntity() {
    return CompleteUploadResponseEntity(
      mediaId: mediaId,
      status: status,
      sha256: sha256,
      size: size,
    );
  }

  factory CompleteUploadResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CompleteUploadResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$CompleteUploadResponseModelToJson(this);
}
