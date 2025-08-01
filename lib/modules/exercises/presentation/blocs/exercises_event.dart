part of 'exercises_bloc.dart';

sealed class ExercisesEvent extends Equatable {
  const ExercisesEvent();
}

class GetExercisesByDayEvent extends ExercisesEvent {
  const GetExercisesByDayEvent();

  @override
  List<Object?> get props => [];
}

class GetExercisesByWeekEvent extends ExercisesEvent {
  final String day;
  const GetExercisesByWeekEvent({required this.day});
  @override
  List<Object?> get props => [day];
}

class GetExercisesByDateEvent extends ExercisesEvent {
  final String day;
  const GetExercisesByDateEvent({required this.day});
  @override
  List<Object?> get props => [day];
}
