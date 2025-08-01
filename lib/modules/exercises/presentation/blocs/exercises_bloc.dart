import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:gymify/core/utils/base_state.dart';
import 'package:gymify/modules/exercises/domain/entities/exercises_entity.dart';
import 'package:gymify/modules/exercises/domain/parameters/get_exercises_by_date.dart';
import 'package:gymify/modules/exercises/domain/parameters/get_exercises_parameters.dart';
import 'package:gymify/modules/exercises/domain/repository/exercises_repository.dart';

part 'exercises_event.dart';

class ExercisesBloc
    extends Bloc<ExercisesEvent, BaseState<List<ExercisesEntity>>> {
  final ExercisesRepository repository;
  ExercisesBloc(this.repository) : super(BaseState<List<ExercisesEntity>>()) {
    on<GetExercisesByDayEvent>(_getExercises);
    on<GetExercisesByWeekEvent>(_getExercisesByWeek);
    on<GetExercisesByDateEvent>(_getExercisesByDate);
  }

  Future<void> _getExercises(GetExercisesByDayEvent event, emit) async {
    emit(state.loading());
    final result = await repository.getExercisesToday();
    result.fold((l) => emit(state.error(l)), (r) => emit(state.success(r)));
  }

  Future<void> _getExercisesByWeek(GetExercisesByWeekEvent event, emit) async {
    emit(state.loading());
    final result = await repository.getExercisesWeek(
      GetExercisesParameters(day: event.day),
    );
    result.fold((l) => emit(state.error(l)), (r) => emit(state.success(r)));
  }

  Future<void> _getExercisesByDate(GetExercisesByDateEvent event, emit) async {
    emit(state.loading());
    final result = await repository.getExercisesMonth(
      GetExercisesByDate(date: event.day),
    );
    result.fold((l) => emit(state.error(l)), (r) => emit(state.success(r)));
  }
}
