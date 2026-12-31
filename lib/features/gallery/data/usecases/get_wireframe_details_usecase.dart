import 'package:dartz/dartz.dart';
import 'package:mainframe_app/core/constants/usecase.dart';
import 'package:mainframe_app/core/errors/failures.dart';
import 'package:mainframe_app/features/gallery/domain/entities/wireframe_details_entity.dart';
import 'package:mainframe_app/features/gallery/domain/repo/gallery_repo.dart';

class GetWireframeDetailsUsecase
    extends UseCase<WireframeDetailsEntity, NoParams> {
  final GalleryRepo _repo;

  GetWireframeDetailsUsecase(this._repo);

  @override
  Future<Either<Failure, WireframeDetailsEntity>> call(NoParams params) =>
      _repo.getWireframeDetails();
}
