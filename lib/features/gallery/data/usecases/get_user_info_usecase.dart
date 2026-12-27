import 'package:dartz/dartz.dart';
import 'package:mainframe_app/core/constants/usecase.dart';
import 'package:mainframe_app/core/errors/failures.dart';
import 'package:mainframe_app/features/gallery/domain/entities/gallery_wireframe_entity.dart';
import 'package:mainframe_app/features/gallery/domain/repo/gallery_repo.dart';

class GetUserInfoUsecase
    extends UseCase<List<GalleryWireframeEntity>, NoParams> {
  final GalleryRepo _repo;

  GetUserInfoUsecase(this._repo);

  @override
  Future<Either<Failure, List<GalleryWireframeEntity>>> call(NoParams params) =>
      _repo.getUserInfo();
}
