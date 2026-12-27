import 'package:dartz/dartz.dart';
import 'package:mainframe_app/core/constants/usecase.dart';
import 'package:mainframe_app/core/errors/failures.dart';
import 'package:mainframe_app/features/pair/domain/repo/pair_repo.dart';

class CheckServerStatusUsecase extends UseCase<void, NoParams> {
  final PairRepo _pairRepo;

  CheckServerStatusUsecase(this._pairRepo);

  @override
  Future<Either<Failure, void>> call(NoParams params) =>
      _pairRepo.checkServerStatus();
}
