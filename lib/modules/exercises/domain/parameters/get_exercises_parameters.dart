import 'package:equatable/equatable.dart';

class GetExercisesParameters extends Equatable {
  final String day;

  const GetExercisesParameters({required this.day});
  @override
  List<Object?> get props => [day];
}
