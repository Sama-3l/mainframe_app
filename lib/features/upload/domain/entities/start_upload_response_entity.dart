// ignore_for_file: public_member_api_docs, sort_constructors_first
class StartUploadResponseEntity {
  final bool alreadyExists;
  final String uploadId;
  final int chunkSize;
  final int chunkCount;
  final String expiresAt;
  final String status;

  StartUploadResponseEntity({
    required this.alreadyExists,
    required this.uploadId,
    required this.chunkSize,
    required this.chunkCount,
    required this.expiresAt,
    required this.status,
  });
}
