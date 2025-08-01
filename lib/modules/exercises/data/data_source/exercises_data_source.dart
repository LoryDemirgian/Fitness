import 'package:gymify/modules/exercises/data/models/exercises_model.dart';
import 'package:gymify/modules/exercises/data/models/meal_model.dart';
import 'package:gymify/modules/exercises/domain/parameters/get_exercises_by_date.dart';
import 'package:gymify/modules/exercises/domain/parameters/get_exercises_parameters.dart';
import 'package:gymify/modules/exercises/domain/parameters/get_meal_parameters.dart';

abstract class ExercisesDataSource {
  Future<List<ExercisesModel>> getExercisesToday();
  Future<List<ExercisesModel>> getExercisesWeek(
    GetExercisesParameters parameters,
  );
  Future<List<ExercisesModel>> getExercisesMonth(GetExercisesByDate parameters);

  Future<MealModel> getMeal(GetMealParameters parameters);
}
