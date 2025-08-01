import 'package:gymify/modules/music/domain/entities/music_entity.dart';

class MusicModel extends MusicEntity {
  const MusicModel({
    required super.id,
    required super.title,
    required super.fileUrl,
    required super.image,
  });

  factory MusicModel.fromJson(Map<String, dynamic> json) {
    return MusicModel(
      id: json["id"],
      title: json["title"],
      fileUrl: json["file_url"],
      image: json["cover_image_url"],
    );
  }
}
