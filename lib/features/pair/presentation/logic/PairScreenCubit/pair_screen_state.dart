part of 'pair_screen_cubit.dart';

sealed class PairScreenState {}

final class PairScreenInitial extends PairScreenState {}

final class PairScreenSuccess extends PairScreenState {
  final List<GalleryWireframeEntity> galleryWireframe;

  PairScreenSuccess({required this.galleryWireframe});
}

final class PairScreenError extends PairScreenState {}
