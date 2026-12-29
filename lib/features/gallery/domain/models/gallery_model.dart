import 'package:json_annotation/json_annotation.dart';
import 'package:mainframe_app/features/gallery/domain/entities/gallery_entity.dart';

part 'gallery_model.g.dart';

@JsonSerializable()
class GalleryModel {
  final String id;
  final String ownerId;
  final String type;
  final String originalFilename;
  final String mimeType;
  final int sizeBytes;
  final DateTime? capturedAt;
  final DateTime sortAt;
  final DateTime uploadedAt;
  final DateTime modifiedAt;
  final int height;
  final int width;
  final String deviceModel;
  final String deviceOs;
  final String status;
  final String? error;
  final String? deletedAt;

  GalleryModel({
    required this.id,
    required this.ownerId,
    required this.type,
    required this.originalFilename,
    required this.mimeType,
    required this.sizeBytes,
    required this.capturedAt,
    required this.sortAt,
    required this.uploadedAt,
    required this.modifiedAt,
    required this.height,
    required this.width,
    required this.deviceModel,
    required this.deviceOs,
    required this.status,
    this.error,
    this.deletedAt,
  });

  factory GalleryModel.fromEntity(GalleryEntity entity) {
    return GalleryModel(
      id: entity.id,
      ownerId: entity.ownerId,
      type: entity.type,
      originalFilename: entity.originalFilename,
      mimeType: entity.mimeType,
      sizeBytes: entity.sizeBytes,
      capturedAt: entity.capturedAt,
      sortAt: entity.sortAt,
      uploadedAt: entity.uploadedAt,
      modifiedAt: entity.modifiedAt,
      height: entity.height,
      width: entity.width,
      deviceModel: entity.deviceModel,
      deviceOs: entity.deviceOs,
      status: entity.status,
      error: entity.error,
      deletedAt: entity.deletedAt,
    );
  }

  GalleryEntity toEntity() {
    return GalleryEntity(
      id: id,
      ownerId: ownerId,
      type: type,
      originalFilename: originalFilename,
      mimeType: mimeType,
      sizeBytes: sizeBytes,
      height: height,
      width: width,
      capturedAt: capturedAt,
      sortAt: sortAt,
      uploadedAt: uploadedAt,
      modifiedAt: modifiedAt,
      deviceModel: deviceModel,
      deviceOs: deviceOs,
      status: status,
      error: error,
      deletedAt: deletedAt,
    );
  }

  factory GalleryModel.fromJson(Map<String, dynamic> json) =>
      _$GalleryModelFromJson(json);

  Map<String, dynamic> toJson() => _$GalleryModelToJson(this);
}
