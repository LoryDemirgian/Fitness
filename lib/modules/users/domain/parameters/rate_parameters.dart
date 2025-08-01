import 'package:gymify/core/utils/base_parameters.dart';

class RateParameters extends BaseParameters {
  final int score;
  final String comment;
  final int id;

  const RateParameters({
    required this.score,
    required this.comment,
    required this.id,
  });
  @override
  List<Object?> get props => [score, comment, id];

  @override
  Map<String, dynamic> toJson() {
    return {"score": score, "comment": comment};
  }
}
