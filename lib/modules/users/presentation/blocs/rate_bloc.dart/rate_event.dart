part of'rate_bloc.dart';

class RateEvent extends Equatable {
  final int id;
  final int score;
  final String comment;

  const RateEvent({
    required this.id,
    required this.score,
    required this.comment,
  });

  @override
  // TODO: implement props
  List<Object?> get props => [id, score, comment];
}
