class CompleteUploadResponseEntity {
  final String mediaId;
  final String status;
  final String sha256;
  final int size;

  CompleteUploadResponseEntity({
    required this.mediaId,
    required this.status,
    required this.sha256,
    required this.size,
  });
}
