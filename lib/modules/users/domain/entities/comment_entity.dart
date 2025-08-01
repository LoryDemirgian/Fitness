import 'package:equatable/equatable.dart';

class CommentEntity extends Equatable {
  final int id;
  final int score;
  final String comment;

  const CommentEntity({
    required this.id,
    required this.score,
    required this.comment,
  });

  @override
  // TODO: implement props
  List<Object?> get props => [id, score, comment];
}
