import 'package:mainframe_app/features/gallery/domain/entities/gallery_entity.dart';

class CompleteUploadResponseEntity {
  final String status;
  final String sha256;
  final int size;
  final GalleryEntity mediaItem;

  CompleteUploadResponseEntity({
    required this.mediaItem,
    required this.status,
    required this.sha256,
    required this.size,
  });
}
