import 'package:dio/dio.dart';

class ChunkUploadEntity {
  final Stream<List<int>> data;
  final String uploadId;
  final int index;
  final String sha256;
  final int length;
  final ProgressCallback onSendProgress;

  ChunkUploadEntity({
    required this.data,
    required this.uploadId,
    required this.index,
    required this.sha256,
    required this.length,
    required this.onSendProgress,
  });
}
