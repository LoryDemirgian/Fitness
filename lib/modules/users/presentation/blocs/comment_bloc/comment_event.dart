part of 'comment_bloc.dart';
class CommentEvent extends Equatable {
  final int id;

  const CommentEvent({required this.id});
  @override
  // TODO: implement props
  List<Object?> get props => [id];
}