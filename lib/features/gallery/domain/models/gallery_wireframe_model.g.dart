// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gallery_wireframe_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GalleryWireframeModel _$GalleryWireframeModelFromJson(
  Map<String, dynamic> json,
) => GalleryWireframeModel(
  date: DateTime.parse(json['date'] as String),
  count: (json['count'] as num).toInt(),
);

Map<String, dynamic> _$GalleryWireframeModelToJson(
  GalleryWireframeModel instance,
) => <String, dynamic>{
  'date': instance.date.toIso8601String(),
  'count': instance.count,
};
