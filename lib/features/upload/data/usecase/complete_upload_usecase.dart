import 'package:dartz/dartz.dart';
import 'package:mainframe_app/core/constants/usecase.dart';
import 'package:mainframe_app/core/errors/failures.dart';
import 'package:mainframe_app/features/upload/domain/entities/complete_upload_response_entity.dart';
import 'package:mainframe_app/features/upload/domain/repo/upload_media_repo.dart';

class CompleteUploadUsecase
    extends UseCase<CompleteUploadResponseEntity, String> {
  final UploadMediaRepo _repo;

  CompleteUploadUsecase({required UploadMediaRepo repository})
    : _repo = repository;

  @override
  Future<Either<Failure, CompleteUploadResponseEntity>> call(String uploadId) =>
      _repo.completeUpload(uploadId);
}
