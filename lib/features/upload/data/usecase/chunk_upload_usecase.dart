import 'package:dartz/dartz.dart';
import 'package:mainframe_app/core/constants/usecase.dart';
import 'package:mainframe_app/core/errors/failures.dart';
import 'package:mainframe_app/features/upload/data/entities/chunk_upload_entity.dart';
import 'package:mainframe_app/features/upload/domain/entities/chunk_upload_response_entity.dart';
import 'package:mainframe_app/features/upload/domain/repo/upload_media_repo.dart';

class ChunkUploadUsecase
    extends UseCase<ChunkUploadResponseEntity, ChunkUploadEntity> {
  final UploadMediaRepo _repo;

  ChunkUploadUsecase({required UploadMediaRepo repository})
    : _repo = repository;

  @override
  Future<Either<Failure, ChunkUploadResponseEntity>> call(
    ChunkUploadEntity params,
  ) => _repo.chunkUpload(params);
}
