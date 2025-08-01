import 'package:dartz/dartz.dart';
import 'package:gymify/core/errors/failure.dart';
import 'package:gymify/modules/exercises/domain/entities/exercises_entity.dart';
import 'package:gymify/modules/exercises/domain/entities/meal_entity.dart';
import 'package:gymify/modules/exercises/domain/parameters/get_exercises_by_date.dart';
import 'package:gymify/modules/exercises/domain/parameters/get_exercises_parameters.dart';
import 'package:gymify/modules/exercises/domain/parameters/get_meal_parameters.dart';

abstract class ExercisesRepository {
  Future<Either<Failure, List<ExercisesEntity>>> getExercisesToday();
  Future<Either<Failure, List<ExercisesEntity>>> getExercisesWeek(
    GetExercisesParameters parameters,
  );
  Future<Either<Failure, List<ExercisesEntity>>> getExercisesMonth(
    GetExercisesByDate parameters,
  );

  Future<Either<Failure, MealEntity>> getMeal(GetMealParameters parameters);
}
