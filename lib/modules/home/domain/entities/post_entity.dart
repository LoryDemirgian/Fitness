import 'package:equatable/equatable.dart';
import 'package:gymify/modules/home/domain/entities/media_entity.dart';

class PostEntity extends Equatable {
  final int id;
  final String content;
  final bool isFavorite;
  final bool isLiked;
  final List<MediaEntity> media;

  const PostEntity({
    required this.id,
    required this.content,
    required this.isFavorite,
    required this.isLiked,
    required this.media,
  });

  @override
  List<Object?> get props => [id, content, isFavorite, isLiked, media];
}
