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
import 'package:mainframe_app/core/constants/usecase.dart';
import 'package:mainframe_app/core/errors/failures.dart';
import 'package:mainframe_app/core/services/secure_storage.dart';
import 'package:mainframe_app/features/gallery/data/entities/gallery_pagination_entity.dart';
import 'package:mainframe_app/features/gallery/data/usecases/get_images_usecase.dart';
import 'package:mainframe_app/features/gallery/data/usecases/get_wireframe_details_usecase.dart';
import 'package:mainframe_app/features/gallery/domain/entities/gallery_date_group.dart';
import 'package:mainframe_app/features/gallery/domain/entities/gallery_entity.dart';
import 'package:mainframe_app/features/gallery/domain/entities/gallery_wireframe_entity.dart';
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
import 'package:photo_manager/photo_manager.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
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
  final GetWireframeDetailsUsecase _getWireframeDetailsUsecase;

  GalleryCubit(
    this._secureStorageService,
    this._getImagesUsecase,
    // this._uploadMediaUsecase,
    this._unpairUsecase,
    this._startUploadUsecase,
    this._chunkUploadUsecase,
    this._completeUploadUsecase,
    this._getWireframeDetailsUsecase,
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
    int total = 0;
    for (int i = 0; i < galleryWireframe.length; i++) {
      state.gallery.add(
        GalleryDateGroup(
          gallery: List<GalleryEntity>.generate(
            galleryWireframe[i].count,
            (_) => GalleryEntity.nullImage(),
          ),
          date: galleryWireframe[i].date,
        ),
      );
      total += galleryWireframe[i].count;
    }
    emit(state.copyWith(pageLoad: false));
    await getWireframeDetails(context, total);
    loadImages(context);
  }

  Future<void> getWireframeDetails(BuildContext context, int totalMedia) async {
    final result = await _getWireframeDetailsUsecase(NoParams());

    result.fold(
      (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: ColorsConstants.background,
            content: Text(e.message, style: TextStyles.labelMedium),
          ),
        );
      },
      (res) {
        final List<MapEntry<String, List<String>>> times = [];
        times.addAll(res.dateTimeList.entries);

        // Sort dates (newest first)
        times.sort((a, b) => b.key.compareTo(a.key));

        // Sort times within each date (newest first)
        for (final entry in times) {
          entry.value.sort((a, b) => b.compareTo(a));
        }
        int dateIndex = 0;
        int mediaIndex = 0;
        for (int i = 0; i < totalMedia; i++) {
          state.gallery[dateIndex].gallery[mediaIndex] = state
              .gallery[dateIndex]
              .gallery[mediaIndex]
              .copyWith(
                sortAt: Methods.isoToDateTime(
                  state.gallery[dateIndex].date,
                  times[dateIndex].value[mediaIndex],
                ),
              );

          if (mediaIndex == state.gallery[dateIndex].gallery.length - 1) {
            dateIndex++;
            mediaIndex = 0;
          } else {
            mediaIndex++;
          }
        }
        emit(state.copyWith());
      },
    );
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
      final assets = await AssetPicker.pickAssets(
        context,
        pickerConfig: AssetPickerConfig(
          requestType: RequestType.image,
          maxAssets: 20,
          limitedPermissionOverlayPredicate: (PermissionState state) => false,
          specialItems: [
            SpecialItem<AssetPathEntity>(
              position: SpecialItemPosition.prepend, // first tile in the grid
              builder: (context, path, permissionState) {
                // Returning null hides the tile
                if (permissionState != PermissionState.limited) return null;

                return InkWell(
                  onTap: () =>
                      PhotoManager.presentLimited(type: RequestType.image),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add_photo_alternate_outlined, size: 32),
                      SizedBox(height: 4),
                      Text('Add more'),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      );
      if (assets == null || assets.isEmpty) return;

      // final files = await Future.wait(
      //   assets.map((asset) async {
      //     final file = await asset.file;
      //     if (file == null) throw Exception('Could not load ${asset.id}');

      //     return GalleryEntity.localImage(
      //       await asset.titleAsync,
      //       lookupMimeType(file.path) ?? 'image/jpeg',
      //       await file.readAsBytes(), // revisit for video previews
      //       asset.height,
      //       asset.width,
      //     );
      //   }),
      // );
      if (!context.mounted) return;

      final result = true;
      // await GoRouter.of(context).pushNamed<bool>(
      //   Routes.imagePreview,
      //   extra: ImagePreviewWidgetEntity(
      //     images: files,
      //     imageIndex: 0,
      //     confirmUpload: true,
      //   ),
      // );

      if (result == true && context.mounted) {
        await uploadImages(context, assets);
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

  int _insertIndex<T>(List<T> list, bool Function(T item) isNewer) {
    int l = 0;
    int r = list.length; // not length - 1, so we can insert at the end

    while (l < r) {
      final mid = l + ((r - l) ~/ 2);
      if (isNewer(list[mid])) {
        l = mid + 1;
      } else {
        r = mid;
      }
    }
    return l;
  }

  void addUploadedMedia(GalleryEntity media) {
    int dateIndex = 0;
    int mediaIndex = 0;

    final day = Methods.getDayDateTime(media.sortAt);

    dateIndex = _insertIndex(
      state.gallery,
      (group) => Methods.getDayDateTime(group.date).isAfter(day),
    );

    final isNewDay =
        dateIndex == state.gallery.length ||
        Methods.getDayDateTime(state.gallery[dateIndex].date) != day;

    mediaIndex = isNewDay
        ? 0
        : _insertIndex(
            state.gallery[dateIndex].gallery,
            (galleryMedia) => galleryMedia.sortAt.isAfter(media.sortAt),
          );
    if (isNewDay) {
      state.gallery.insert(
        dateIndex,
        GalleryDateGroup(gallery: [media], date: day),
      );
    } else {
      state.gallery[dateIndex].gallery.insert(mediaIndex, media);
    }

    emit(state.copyWith());
  }

  Future<void> uploadImages(
    BuildContext context,
    List<AssetEntity> assets,
  ) async {
    final info = DeviceInfoPlugin();
    String name = 'Device';
    String platform = 'android';

    if (Platform.isAndroid) {
      final a = await info.androidInfo;
      name = '${a.manufacturer} ${a.model}';
    } else if (Platform.isIOS) {
      final i = await info.iosInfo;
      name = i.name;
      platform = 'ios';
    }

    for (final asset in assets) {
      final source = await asset.file;
      if (source == null) continue;

      final mimeType =
          lookupMimeType(source.path) ?? 'application/octet-stream';
      final file = XFile(source.path, mimeType: mimeType);
      final size = await file.length();

      final capturedAt = asset.createDateTime
          .toIso8601String(); // the gallery time
      final width = asset.width;
      final height = asset.height;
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
                  addUploadedMedia(res.mediaItem);
                  // await loadImages(context);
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
