part of 'gallery_cubit.dart';

sealed class GalleryState {
  final List<GalleryDateGroup> gallery;
  final int dateIndex;
  final int mediaIndex;
  final bool pageLoad;
  final bool loadMoreImages;
  final PaginationMeta? paginationMeta;
  final bool uploadLoading;

  const GalleryState({
    required this.gallery,
    required this.pageLoad,
    this.dateIndex = 0,
    this.mediaIndex = 0,
    this.paginationMeta,
    this.loadMoreImages = false,
    this.uploadLoading = false,
  });

  GalleryState copyWith({
    List<GalleryDateGroup>? gallery,
    int? dateIndex,
    int? mediaIndex,
    bool? pageLoad,
    bool? loadMoreImages,
    PaginationMeta? paginationMeta,
    int? page,
    bool? uploadLoading,
  }) {
    return GalleryUpdate(
      gallery: gallery ?? this.gallery,
      pageLoad: pageLoad ?? this.pageLoad,
      dateIndex: dateIndex ?? this.dateIndex,
      mediaIndex: mediaIndex ?? this.mediaIndex,
      paginationMeta: paginationMeta ?? this.paginationMeta,
      loadMoreImages: loadMoreImages ?? this.loadMoreImages,
      uploadLoading: uploadLoading ?? this.uploadLoading,
    );
  }
}

final class GalleryUpdate extends GalleryState {
  GalleryUpdate({
    required super.gallery,
    super.loadMoreImages,
    super.dateIndex,
    super.mediaIndex,
    required super.pageLoad,
    super.paginationMeta,
    super.uploadLoading,
  });
}
