import 'package:gymify/modules/home/data/models/media_model.dart';
import 'package:gymify/modules/home/domain/entities/post_entity.dart';

class PostModel extends PostEntity {
  const PostModel({
    required super.id,
    required super.content,
    required super.isFavorite,
    required super.isLiked,
    required super.media,
  });
  factory PostModel.fromJson(Map<String, dynamic> json) {
    final List<MediaModel> media = [];
    (json["media"] as List)
        .map((e) => media.add(MediaModel.fromJson(e)))
        .toList();
    return PostModel(
      id: json["id"],
      content: json["content"],
      isFavorite: json["favorited_by_user"],
      isLiked: json["liked_by_user"],
      media: media,
    );
  }
}
