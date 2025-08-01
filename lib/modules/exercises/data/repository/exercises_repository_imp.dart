import 'package:dartz/dartz.dart';
import 'package:gymify/core/errors/errors_handler.dart';
import 'package:gymify/core/errors/failure.dart';
import 'package:gymify/modules/exercises/data/data_source/exercises_data_source.dart';
import 'package:gymify/modules/exercises/domain/entities/exercises_entity.dart';
import 'package:gymify/modules/exercises/domain/entities/meal_entity.dart';
import 'package:gymify/modules/exercises/domain/parameters/get_exercises_by_date.dart';
import 'package:gymify/modules/exercises/domain/parameters/get_exercises_parameters.dart';
import 'package:gymify/modules/exercises/domain/parameters/get_meal_parameters.dart';
import 'package:gymify/modules/exercises/domain/repository/exercises_repository.dart';

class ExercisesRepositoryImp extends ExercisesRepository {
  final ExercisesDataSource dataSource;
  ExercisesRepositoryImp(this.dataSource);
  @override
  Future<Either<Failure, List<ExercisesEntity>>> getExercisesToday() {
    return ErrorsHandler.handleEither(() => dataSource.getExercisesToday());
  }

  @override
  Future<Either<Failure, List<ExercisesEntity>>> getExercisesWeek(
    GetExercisesParameters parameters,
  ) {
    return ErrorsHandler.handleEither(
      () => dataSource.getExercisesWeek(parameters),
    );
  }

  @override
  Future<Either<Failure, List<ExercisesEntity>>> getExercisesMonth(
    GetExercisesByDate parameters,
  ) {
    return ErrorsHandler.handleEither(
      () => dataSource.getExercisesMonth(parameters),
    );
  }

  @override
  Future<Either<Failure, MealEntity>> getMeal(GetMealParameters parameters) {
    return ErrorsHandler.handleEither(() => dataSource.getMeal(parameters));
  }
}
