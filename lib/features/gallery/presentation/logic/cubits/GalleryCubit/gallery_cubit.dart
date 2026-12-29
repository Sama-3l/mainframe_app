// ignore_for_file: use_build_context_synchronously

import 'dart:io';
import 'dart:math';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import 'package:mainframe_app/core/client/api_response.dart';
import 'package:mainframe_app/core/common/functions/methods.dart';
import 'package:mainframe_app/core/constants/constants.dart';
import 'package:mainframe_app/core/constants/theme.dart';
import 'package:mainframe_app/core/errors/failures.dart';
import 'package:mainframe_app/core/services/secure_storage.dart';
import 'package:mainframe_app/features/gallery/data/entities/gallery_pagination_entity.dart';
import 'package:mainframe_app/features/gallery/data/usecases/get_images_usecase.dart';
import 'package:mainframe_app/features/gallery/domain/entities/gallery_date_group.dart';
import 'package:mainframe_app/features/gallery/domain/entities/gallery_entity.dart';
import 'package:mainframe_app/features/gallery/domain/entities/gallery_wireframe_entity.dart';
import 'package:mainframe_app/features/gallery/domain/entities/image_preview_widget_entity.dart';
import 'package:mainframe_app/features/pair/data/usecases/unpair_usecase.dart';
import 'package:mainframe_app/features/upload/data/entities/chunk_upload_entity.dart';
import 'package:mainframe_app/features/upload/data/entities/start_upload_entity.dart';
import 'package:mainframe_app/features/upload/data/usecase/chunk_upload_usecase.dart';
import 'package:mainframe_app/features/upload/data/usecase/complete_upload_usecase.dart';
import 'package:mainframe_app/features/upload/data/usecase/start_upload_usecase.dart';
import 'package:mainframe_app/features/upload/domain/entities/start_upload_response_entity.dart';
import 'package:mainframe_app/router/app_route_constants.dart';
import "package:mime/mime.dart";
import 'package:crypto/crypto.dart';
// import 'package:photo_manager/photo_manager.dart';

part 'gallery_state.dart';

class GalleryCubit extends Cubit<GalleryState> {
  final SecureStorageService _secureStorageService;
  final GetImagesUsecase _getImagesUsecase;
  // final UploadMediaUsecase _uploadMediaUsecase;
  final UnpairUsecase _unpairUsecase;

  final StartUploadUsecase _startUploadUsecase;
  final ChunkUploadUsecase _chunkUploadUsecase;
  final CompleteUploadUsecase _completeUploadUsecase;

  GalleryCubit(
    this._secureStorageService,
    this._getImagesUsecase,
    // this._uploadMediaUsecase,
    this._unpairUsecase,
    this._startUploadUsecase,
    this._chunkUploadUsecase,
    this._completeUploadUsecase,
  ) : super(GalleryUpdate(gallery: [], pageLoad: true));

  Future<void> unpair(BuildContext context) async {
    // _secureStorageService.deleteAll();
    // GoRouter.of(context).goNamed(Routes.pair);
    final deviceToken = await _secureStorageService.read(
      AppConstants.deviceToken,
    );
    if (deviceToken != null) {
      final deviceId = deviceToken.split(".")[0];
      await _unpairUsecase(deviceId);
      _secureStorageService.deleteAll();
      GoRouter.of(context).goNamed(Routes.pair);
    } else {
      _secureStorageService.deleteAll();
      GoRouter.of(context).goNamed(Routes.pair);
    }
  }

  void updateImages(List<GalleryEntity> gallery) {
    int dateIndex = state.dateIndex;
    int mediaIndex = state.mediaIndex;
    for (var mediaItem in gallery) {
      state.gallery[dateIndex].gallery[mediaIndex] = mediaItem;
      if (mediaIndex == state.gallery[dateIndex].gallery.length - 1) {
        dateIndex++;
        mediaIndex = 0;
      } else {
        mediaIndex++;
      }
    }
    emit(state.copyWith(dateIndex: dateIndex, mediaIndex: mediaIndex));
  }

  Future<void> initializeGallery(
    BuildContext context,
    List<GalleryWireframeEntity> galleryWireframe,
  ) async {
    for (int i = 0; i < galleryWireframe.length; i++) {
      state.gallery.add(
        GalleryDateGroup(
          gallery: List<GalleryEntity?>.filled(galleryWireframe[i].count, null),
          date: galleryWireframe[i].date,
        ),
      );
    }
    emit(state.copyWith());
    loadImages(context);
  }

  Future<void> loadImages(BuildContext context) async {
    emit(state.copyWith(loadMoreImages: true));

    final response = await _getImagesUsecase(
      GalleryPaginationEntity(
        page: (state.paginationMeta?.page ?? 0) + 1,
        limit: 20,
      ),
    );

    response.fold(
      (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: ColorsConstants.background,
            content: Text(e.message, style: TextStyles.labelMedium),
          ),
        );
        emit(state.copyWith(pageLoad: false, loadMoreImages: false));
      },
      (response) {
        emit(
          state.copyWith(
            paginationMeta: response.paginationMeta,
            loadMoreImages: false,
            pageLoad: false,
          ),
        );
        updateImages(response.gallery);
        emit(state.copyWith(paginationMeta: response.paginationMeta));
      },
    );
  }

  Future<void> pickImages(BuildContext context) async {
    try {
      final picker = ImagePicker();
      final List<XFile> picked = await picker.pickMultipleMedia(
        imageQuality: 100,
      );

      if (picked.isEmpty || !context.mounted) return;
      final files = await Future.wait(
        picked.map((e) async {
          final bytes = await e.readAsBytes();
          final mimeType = e.mimeType ?? lookupMimeType(e.path) ?? 'image/jpeg';
          final isVideo = mimeType.startsWith('video/');

          int height, width;
          if (isVideo) {
            final size = await Methods.videoSize(e.path);
            width = size.$1;
            height = size.$2;
          } else {
            final size = await Methods.imageSize(e.path);
            width = size.$1;
            height = size.$2;
          }
          return GalleryEntity.localImage(
            e.name,
            mimeType,
            bytes,
            height,
            width,
          );
        }),
      );
      // Use the selected images

      final result =
          await GoRouter.of(context).pushNamed(
                Routes.imagePreview,
                extra: ImagePreviewWidgetEntity(
                  images: files,
                  imageIndex: 0,
                  confirmUpload: true,
                ),
              )
              as bool?;
      if (result != null && result) {
        uploadImages(context, picked);
      }
    } catch (e) {
      debugPrint('Image pick failed: $e');
    }
  }

  Future<Either<Failure, bool>> chunkUpload(
    File file,
    StartUploadResponseEntity session,
  ) async {
    final uploadId = session.uploadId;
    final total = await file.length();

    for (int i = 0; i < session.chunkCount; i++) {
      final start = i * session.chunkSize;
      final end = min(start + session.chunkSize, total);
      final length = end - start;

      final digest = await sha256.bind(file.openRead(start, end)).first;

      final res = await _chunkUploadUsecase(
        ChunkUploadEntity(
          data: file.openRead(start, end),
          uploadId: uploadId,
          index: i,
          sha256: digest.toString(),
          length: length,
          onSendProgress: (sent, total) {},
        ),
      );

      res.fold((err) {
        return Left(err);
      }, (res) {});
    }
    return Right(true);
  }

  Future<void> uploadImages(BuildContext context, List<XFile> picked) async {
    final info = DeviceInfoPlugin();
    String name = "Device";
    String? platform = "android";

    if (Platform.isAndroid) {
      final a = await info.androidInfo;
      name = '${a.manufacturer} ${a.model}';
      platform = 'android';
    }
    if (Platform.isIOS) {
      final i = await info.iosInfo;
      name = i.name;
      platform = 'ios';
    }

    for (final file in picked) {
      final size = await file.length();
      final mimeType =
          file.mimeType ??
          lookupMimeType(file.path) ??
          'application/octet-stream';
      final capturedAt = (await file.lastModified()).toUtc().toIso8601String();
      final isVideo = mimeType.startsWith('video/');

      int height, width;
      if (isVideo) {
        final size = await Methods.videoSize(file.path);
        width = size.$1;
        height = size.$2;
      } else {
        final size = await Methods.imageSize(file.path);
        width = size.$1;
        height = size.$2;
      }
      final response = await _startUploadUsecase(
        StartUploadEntity(
          filename: file.name,
          size: size,
          mimeType: mimeType,
          sha256: null,
          deviceModel: name,
          deviceOS: platform,
          capturedAt: capturedAt,
          height: height,
          width: width,
        ),
      );

      response.fold(
        (e) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: ColorsConstants.background,
              content: Text(
                e.message,
                style: TextStyles.titleMedium.copyWith(
                  color: ColorsConstants.onBackground,
                ),
              ),
            ),
          );
        },
        (response) async {
          final currFile = File(file.path);
          final chunksRes = await chunkUpload(currFile, response);

          chunksRes.fold(
            (err) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: ColorsConstants.background,
                  content: Text(
                    err.message,
                    style: TextStyles.titleMedium.copyWith(
                      color: ColorsConstants.onBackground,
                    ),
                  ),
                ),
              );
            },
            (_) async {
              final complete = await _completeUploadUsecase(response.uploadId);

              complete.fold(
                (err) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: ColorsConstants.background,
                      content: Text(
                        err.message,
                        style: TextStyles.titleMedium.copyWith(
                          color: ColorsConstants.onBackground,
                        ),
                      ),
                    ),
                  );
                },
                (res) async {
                  await loadImages(context);
                  emit(state.copyWith(uploadLoading: false));
                },
              );
            },
          );
        },
      );
    }
  }

  // Future<void> uploadImages(BuildContext context, List<XFile> picked) async {
  //   final files = await Future.wait(
  //     picked.map((x) => MultipartFile.fromFile(x.path, filename: x.name)),
  //   );

  //   final formData = FormData();
  //   for (final file in files) {
  //     formData.files.add(
  //       MapEntry('images', file),
  //     ); // e.g. 'files', 'images', 'media'
  //   }
  //   emit(state.copyWith(uploadLoading: true));
  //   final response = await _uploadMediaUsecase(
  //     UploadMediaEntity(formData: formData),
  //   );

  //   response.fold(
  //     (e) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(
  //           backgroundColor: ColorsConstants.background,
  //           content: Text(
  //             e.message,
  //             style: TextStyles.titleMedium.copyWith(
  //               color: ColorsConstants.onBackground,
  //             ),
  //           ),
  //         ),
  //       );
  //     },
  //     (response) async {
  //       await loadImages(context);
  //       emit(state.copyWith(uploadLoading: false));
  //     },
  //   );
  // }
}
