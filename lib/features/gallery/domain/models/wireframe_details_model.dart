import 'package:mainframe_app/features/gallery/domain/entities/wireframe_details_entity.dart';

class WireframeDetailsModel {
  final Map<String, List<String>> dateTimeList;

  WireframeDetailsModel({required this.dateTimeList});

  factory WireframeDetailsModel.fromEntity(WireframeDetailsEntity entity) =>
      WireframeDetailsModel(dateTimeList: entity.dateTimeList);

  WireframeDetailsEntity toEntity() =>
      WireframeDetailsEntity(dateTimeList: dateTimeList);

  factory WireframeDetailsModel.fromJson(Map<String, dynamic> json) {
    return WireframeDetailsModel(
      dateTimeList: json.map(
        (key, value) => MapEntry(key, List<String>.from(value)),
      ),
    );
  }

  Map<String, dynamic> toJson() => dateTimeList;
}
