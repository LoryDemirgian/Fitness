import 'package:gymify/modules/events/domain/entities/events_entity.dart';
import 'package:gymify/modules/events/domain/entities/media_event_entity.dart';

class EventsModel extends EventsEntity {
  const EventsModel({
    required super.id,
    required super.title,
    required super.description,
    required super.type,
    required super.prize,
    required super.media,
  });

  factory EventsModel.fromJson(Map<String, dynamic> json) {
    final List<MediaEventModel> media = [];
    (json["media"] as List)
        .map((e) => media.add(MediaEventModel.fromJson(e)))
        .toList();
    return EventsModel(
      id: json["id"],
      title: json["title"],
      description: json["description"],
      type: json["type"],
      prize: json["prize"],
      media: media,
    );
  }
}

class MediaEventModel extends MediaEventEntity {
  const MediaEventModel({
    required super.id,
    required super.file,
    required super.type,
  });
  factory MediaEventModel.fromJson(Map<String, dynamic> json) {
    return MediaEventModel(
      id: json["id"],
      file: json["file_url"],
      type: json["type"],
    );
  }
}
