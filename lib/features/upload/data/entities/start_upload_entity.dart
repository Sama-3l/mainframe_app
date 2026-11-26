class StartUploadEntity {
  final String filename;
  final int size;
  final String mimeType;
  final String? sha256;
  final String deviceModel;
  final String deviceOS;
  final String capturedAt;

  StartUploadEntity({
    required this.filename,
    required this.size,
    required this.mimeType,
    this.sha256,
    required this.deviceModel,
    required this.deviceOS,
    required this.capturedAt,
  });

  Map<String, dynamic> toJson() {
    return {
      "filename": filename,
      "size": size,
      "mimeType": mimeType,
      "sha256": sha256,
      "deviceModel": deviceModel,
      "deviceOS": deviceOS,
      "capturedAt": capturedAt,
    };
  }
}
