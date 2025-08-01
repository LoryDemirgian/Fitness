import 'package:gymify/modules/users/domain/entities/comment_entity.dart';

class CommentModel extends CommentEntity {
  const CommentModel({
    required super.id,
    required super.score,
    required super.comment,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) {
    return CommentModel(
      id: json["id"],
      score: json["score"],
      comment: json["comment"],
    );
  }
}
