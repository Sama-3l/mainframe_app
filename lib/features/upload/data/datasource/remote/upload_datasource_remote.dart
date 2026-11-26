import 'package:dio/dio.dart';
import 'package:mainframe_app/core/client/api_response.dart';
import 'package:mainframe_app/core/client/api_service.dart';
import 'package:mainframe_app/core/utils/functions/datasource_method.dart';
import 'package:mainframe_app/features/upload/domain/models/chunk_upload_response_model.dart';
import 'package:mainframe_app/features/upload/domain/models/complete_upload_model.dart';
import 'package:mainframe_app/features/upload/domain/models/start_upload_response_model.dart';
import 'package:mainframe_app/features/upload/domain/models/upload_media_response_model.dart';

abstract class UploadDatasourceRemote {
  Future<ApiResponse<List<UploadMediaElementModel>>> upload(FormData body);
  Future<ApiResponse<StartUploadResponseModel>> startUpload(
    Map<String, dynamic> body,
  );
  Future<ApiResponse<ChunkUploadResponseModel>> chunkUpload(
    String uploadId,
    int index,
    Stream<List<int>> data,
    int contentLength,
    String chunkSha256,
    ProgressCallback? onSendProgress,
  );
  Future<ApiResponse<CompleteUploadResponseModel>> completeUpload(
    String uploadId,
  );
}

// // ─── Implementation ──────────────────────────────────────────────────────────

class UploadDatasourceRemoteImpl implements UploadDatasourceRemote {
  final ApiService _api;

  UploadDatasourceRemoteImpl({required this._api});
  // _supabase = supabase ?? Supabase.instance.client;

  @override
  Future<ApiResponse<List<UploadMediaElementModel>>> upload(body) =>
      genericDataSourceMethod(method: () => _api.uploadData(body));

  @override
  Future<ApiResponse<StartUploadResponseModel>> startUpload(
    Map<String, dynamic> body,
  ) => genericDataSourceMethod(method: () => _api.startUpload(body));

  @override
  Future<ApiResponse<ChunkUploadResponseModel>> chunkUpload(
    String uploadId,
    int index,
    Stream<List<int>> data,
    int contentLength,
    String chunkSha256,
    ProgressCallback? onSendProgress,
  ) => genericDataSourceMethod(
    method: () => _api.uploadChunk(
      uploadId,
      index,
      data,
      'application/octet-stream',
      contentLength,
      chunkSha256,
      onSendProgress,
    ),
  );

  @override
  Future<ApiResponse<CompleteUploadResponseModel>> completeUpload(
    String uploadId,
  ) => genericDataSourceMethod(method: () => _api.completeUpload(uploadId));
}
