import 'package:dartz/dartz.dart';
import 'package:mainframe_app/core/constants/usecase.dart';
import 'package:mainframe_app/core/errors/failures.dart';
import 'package:mainframe_app/features/upload/data/entities/start_upload_entity.dart';
import 'package:mainframe_app/features/upload/domain/entities/start_upload_response_entity.dart';
import 'package:mainframe_app/features/upload/domain/repo/upload_media_repo.dart';

class StartUploadUsecase
    extends UseCase<StartUploadResponseEntity, StartUploadEntity> {
  final UploadMediaRepo _repo;

  StartUploadUsecase({required UploadMediaRepo repository})
    : _repo = repository;

  @override
  Future<Either<Failure, StartUploadResponseEntity>> call(
    StartUploadEntity params,
  ) => _repo.startUpload(params.toJson());
}
