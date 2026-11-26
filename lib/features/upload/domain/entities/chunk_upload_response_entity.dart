class ChunkUploadResponseEntity {
  final int index;
  final int size;
  final String sha256;

  ChunkUploadResponseEntity({
    required this.index,
    required this.size,
    required this.sha256,
  });
}
