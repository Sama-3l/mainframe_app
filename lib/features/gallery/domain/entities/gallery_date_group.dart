import 'package:mainframe_app/features/gallery/domain/entities/gallery_entity.dart';

class GalleryDateGroup {
  final List<GalleryEntity?> gallery;
  final DateTime date;

  GalleryDateGroup({required this.gallery, required this.date});
}
