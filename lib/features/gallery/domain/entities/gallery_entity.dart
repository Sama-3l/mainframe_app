// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:typed_data';

class GalleryEntity {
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
  final Uint8List? bytes;

  GalleryEntity({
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
    this.bytes,
    this.error,
    this.deletedAt,
  });

  GalleryEntity updateSortAtDate(DateTime sortAt) {
    return copyWith(sortAt: sortAt);
  }

  factory GalleryEntity.localImage(
    String filename,
    String mimeType,
    Uint8List bytes,
    int height,
    int width,
  ) {
    return GalleryEntity(
      id: "",
      ownerId: "",
      type: "",
      originalFilename: filename,
      mimeType: mimeType,
      sizeBytes: 0,
      capturedAt: DateTime.now(),
      sortAt: DateTime.now(),
      uploadedAt: DateTime.now(),
      modifiedAt: DateTime.now(),
      height: height,
      width: width,
      deviceModel: "",
      deviceOs: "",
      status: "",
      bytes: bytes,
    );
  }

  factory GalleryEntity.nullImage() {
    return GalleryEntity(
      id: "",
      ownerId: "",
      type: "",
      originalFilename: "",
      mimeType: "",
      sizeBytes: 0,
      capturedAt: DateTime.now(),
      sortAt: DateTime.now(),
      uploadedAt: DateTime.now(),
      modifiedAt: DateTime.now(),
      height: 0,
      width: 0,
      deviceModel: "",
      deviceOs: "",
      status: "",
    );
  }

  GalleryEntity copyWith({
    String? id,
    String? ownerId,
    String? type,
    String? originalFilename,
    String? mimeType,
    int? sizeBytes,
    DateTime? capturedAt,
    DateTime? sortAt,
    DateTime? uploadedAt,
    DateTime? modifiedAt,
    int? height,
    int? width,
    String? deviceModel,
    String? deviceOs,
    String? status,
    String? error,
    String? deletedAt,
    Uint8List? bytes,
  }) {
    return GalleryEntity(
      id: id ?? this.id,
      ownerId: ownerId ?? this.ownerId,
      type: type ?? this.type,
      originalFilename: originalFilename ?? this.originalFilename,
      mimeType: mimeType ?? this.mimeType,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      capturedAt: capturedAt ?? this.capturedAt,
      sortAt: sortAt ?? this.sortAt,
      uploadedAt: uploadedAt ?? this.uploadedAt,
      modifiedAt: modifiedAt ?? this.modifiedAt,
      height: height ?? this.height,
      width: width ?? this.width,
      deviceModel: deviceModel ?? this.deviceModel,
      deviceOs: deviceOs ?? this.deviceOs,
      status: status ?? this.status,
      error: error ?? this.error,
      deletedAt: deletedAt ?? this.deletedAt,
      bytes: bytes ?? this.bytes,
    );
  }
}

// {
//                 "id": "3bd3e062-19ae-41ec-a3ad-372439ea401d",
//                 "ownerId": "66c54d4475785310b5a01eb795e684c5",
//                 "type": "photo",
//                 "originalFilename": "9.png",
//                 "mimeType": "image/png",
//                 "sizeBytes": 1675509,
//                 "capturedAt": "2026-11-26T18:03:00+05:30",
//                 "sortAt": "2026-11-26T18:18:56.060Z",
//                 "uploadedAt": "2026-11-26T18:18:56.060Z",
//                 "modifiedAt": "2026-11-26T18:18:56.060Z",
//                 "deviceModel": "Pixel 8",
//                 "deviceOs": "Android 15",
//                 "status": "ready",
//                 "error": null,
//                 "deletedAt": null
//             }
