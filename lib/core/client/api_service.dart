import 'package:dio/dio.dart';
import 'package:mainframe_app/core/client/api_response.dart';
import 'package:mainframe_app/core/constants/api_endpoints.dart';
import 'package:mainframe_app/features/gallery/domain/models/gallery_model.dart';
import 'package:mainframe_app/features/gallery/domain/models/gallery_wireframe_model.dart';
import 'package:mainframe_app/features/gallery/domain/models/wireframe_details_model.dart';
import 'package:mainframe_app/features/pair/domain/models/pair_response_model.dart';
import 'package:mainframe_app/features/upload/domain/models/chunk_upload_response_model.dart';
import 'package:mainframe_app/features/upload/domain/models/complete_upload_model.dart';
import 'package:mainframe_app/features/upload/domain/models/delete_media_response_model.dart';
import 'package:mainframe_app/features/upload/domain/models/start_upload_response_model.dart';
import 'package:mainframe_app/features/upload/domain/models/upload_media_response_model.dart';
import 'package:retrofit/retrofit.dart';

part 'api_service.g.dart';

/// dart run build_runner build --delete-conflicting-outputs

@RestApi()
abstract class ApiService {
  factory ApiService(Dio dio, {String? baseUrl}) = _ApiService;

  @GET(ApiEndpoints.health)
  Future<ApiResponse<void>> checkServerStatus();

  @GET(ApiEndpoints.fetchUser)
  Future<ApiResponse<List<GalleryWireframeModel>>> getUserInfo();

  // /// POST /auth/bootstrap
  @POST(ApiEndpoints.upload)
  Future<ApiResponse<List<UploadMediaElementModel>>> uploadData(
    @Body() FormData body,
  );

  @GET(ApiEndpoints.loadMedia)
  Future<ApiResponse<List<GalleryModel>>> getImages(
    @Query('page') int page,
    @Query('limit') int limit,
  );

  @DELETE("${ApiEndpoints.images}/{mediaId}")
  Future<ApiResponse<DeleteMediaResponseModel>> deleteImage(
    @Path('mediaId') String mediaId,
  );

  @POST(ApiEndpoints.pair)
  Future<ApiResponse<PairResponseModel>> pair(
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiEndpoints.unpair)
  Future<ApiResponse<void>> unpair(@Query('deviceId') String deviceId);

  @POST(ApiEndpoints.uploadV2)
  Future<ApiResponse<StartUploadResponseModel>> startUpload(
    @Body() Map<String, dynamic> body,
  );

  @PUT('${ApiEndpoints.uploadV2}/{uploadId}/chunks/{index}')
  Future<ApiResponse<ChunkUploadResponseModel>> uploadChunk(
    @Path('uploadId') String uploadId,
    @Path('index') int index,
    @Body() Stream<List<int>> data,
    @Header('Content-Type')
    String contentType, // pass 'application/octet-stream'
    @Header('Content-Length') int contentLength,
    @Header('X-Chunk-SHA256') String chunkSha256,
    @SendProgress() ProgressCallback? onSendProgress,
  );

  @POST("${ApiEndpoints.uploadV2}/{uploadId}/complete")
  Future<ApiResponse<CompleteUploadResponseModel>> completeUpload(
    @Path('uploadId') String uploadId,
  );

  @GET(ApiEndpoints.getWireframeDetails)
  Future<ApiResponse<WireframeDetailsModel>> getWireframeDetails();
}
