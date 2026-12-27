import 'package:bloc/bloc.dart';
import 'package:mainframe_app/core/config/api_config.dart';
import 'package:mainframe_app/core/constants/constants.dart';
import 'package:mainframe_app/core/constants/usecase.dart';
import 'package:mainframe_app/core/services/secure_storage.dart';
import 'package:mainframe_app/features/gallery/data/usecases/get_user_info_usecase.dart';
import 'package:mainframe_app/features/gallery/domain/entities/gallery_wireframe_entity.dart';
import 'package:mainframe_app/injection/injection_container.dart';

part 'splash_screen_state.dart';

class SplashScreenCubit extends Cubit<SplashScreenState> {
  final SecureStorageService secureStorage;
  final GetUserInfoUsecase getUserInfoUsecase;

  SplashScreenCubit({
    required this.secureStorage,
    required this.getUserInfoUsecase,
  }) : super(SplashScreenInitial());

  Future<void> initialize() async {
    final url = await secureStorage.read(AppConstants.apiURL);

    if (url != null && url.isNotEmpty) {
      sl<ApiConfig>().baseUrl = url;

      final result = await getUserInfoUsecase(NoParams());

      result.fold(
        (_) {
          secureStorage.deleteAll();
          emit(SplashScreenError());
        },
        (result) {
          emit(SplashScreenSuccess(galleryWireFrame: result));
        },
      );
    } else {
      secureStorage.deleteAll();
      emit(SplashScreenError());
    }
  }
}
