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
