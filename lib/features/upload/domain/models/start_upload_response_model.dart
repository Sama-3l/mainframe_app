// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:mainframe_app/features/upload/domain/entities/start_upload_response_entity.dart';

part 'start_upload_response_model.g.dart';

@JsonSerializable()
class StartUploadResponseModel {
  final bool alreadyExists;
  final String uploadId;
  final int chunkSize;
  final int chunkCount;
  final String expiresAt;
  final String status;

  StartUploadResponseModel({
    required this.alreadyExists,
    required this.uploadId,
    required this.chunkSize,
    required this.chunkCount,
    required this.expiresAt,
    required this.status,
  });

  StartUploadResponseModel copyWith({
    bool? alreadyExists,
    String? uploadId,
    int? chunkSize,
    int? chunkCount,
    String? expiresAt,
    String? status,
  }) {
    return StartUploadResponseModel(
      alreadyExists: alreadyExists ?? this.alreadyExists,
      uploadId: uploadId ?? this.uploadId,
      chunkSize: chunkSize ?? this.chunkSize,
      chunkCount: chunkCount ?? this.chunkCount,
      expiresAt: expiresAt ?? this.expiresAt,
      status: status ?? this.status,
    );
  }

  factory StartUploadResponseModel.fromEntity(
    StartUploadResponseEntity entity,
  ) {
    return StartUploadResponseModel(
      alreadyExists: entity.alreadyExists,
      uploadId: entity.uploadId,
      chunkSize: entity.chunkSize,
      chunkCount: entity.chunkCount,
      expiresAt: entity.expiresAt,
      status: entity.status,
    );
  }

  StartUploadResponseEntity toEntity() {
    return StartUploadResponseEntity(
      alreadyExists: alreadyExists,
      uploadId: uploadId,
      chunkSize: chunkSize,
      chunkCount: chunkCount,
      expiresAt: expiresAt,
      status: status,
    );
  }

  factory StartUploadResponseModel.fromJson(Map<String, dynamic> json) =>
      _$StartUploadResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$StartUploadResponseModelToJson(this);
}
