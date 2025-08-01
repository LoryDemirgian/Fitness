import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gymify/core/utils/base_state.dart';
import 'package:gymify/modules/exercises/domain/entities/meal_entity.dart';
import 'package:gymify/modules/exercises/domain/parameters/get_meal_parameters.dart';
import 'package:gymify/modules/exercises/domain/repository/exercises_repository.dart';

part 'meals_event.dart';

class MealsBloc extends Bloc<MealsEvent, BaseState<MealEntity>> {
  final ExercisesRepository repository;
  MealsBloc(this.repository) : super(BaseState<MealEntity>()) {
    on<GetMealsEvent>(_getMeals);
  }

  Future<void> _getMeals(GetMealsEvent event, emit) async {
    emit(state.loading());
    final result = await repository.getMeal(
      GetMealParameters(meal: event.meal),
    );
    result.fold((l) => emit(state.error(l)), (r) => emit(state.success(r)));
  }
}
