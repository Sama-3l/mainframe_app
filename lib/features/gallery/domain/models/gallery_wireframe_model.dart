import 'package:json_annotation/json_annotation.dart';
import 'package:mainframe_app/features/gallery/domain/entities/gallery_wireframe_entity.dart';

part 'gallery_wireframe_model.g.dart';

@JsonSerializable()
class GalleryWireframeModel {
  final DateTime date;
  final int count;

  GalleryWireframeModel({required this.date, required this.count});

  factory GalleryWireframeModel.fromEntity(GalleryWireframeEntity entity) =>
      GalleryWireframeModel(date: entity.date, count: entity.count);

  GalleryWireframeEntity toEntity() =>
      GalleryWireframeEntity(date: date, count: count);

  factory GalleryWireframeModel.fromJson(Map<String, dynamic> json) =>
      _$GalleryWireframeModelFromJson(json);

  Map<String, dynamic> toJson() => _$GalleryWireframeModelToJson(this);
}
