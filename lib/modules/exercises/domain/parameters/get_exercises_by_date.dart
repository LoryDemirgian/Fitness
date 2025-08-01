import 'package:equatable/equatable.dart';

class GetExercisesByDate extends Equatable {
  final String date;

  const GetExercisesByDate({required this.date});
  @override
  List<Object?> get props => [date];
}
