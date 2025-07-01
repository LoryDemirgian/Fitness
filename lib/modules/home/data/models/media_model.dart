import 'package:gymify/modules/home/domain/entities/media_entity.dart';

class MediaModel extends MediaEntity {
  const MediaModel({
    required super.id,
    required super.url,
    required super.type,
  });
  factory MediaModel.fromJson(Map<String, dynamic> json) {
    return MediaModel(id: json["id"], url: json["url"], type: json["type"]);
  }
}
