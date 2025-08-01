import 'package:gymify/core/constants/apis_urls.dart';
import 'package:gymify/core/services/api_services.dart';
import 'package:gymify/core/utils/app_response.dart';
import 'package:gymify/modules/exercises/data/data_source/exercises_data_source.dart';
import 'package:gymify/modules/exercises/data/models/exercises_model.dart';
import 'package:gymify/modules/exercises/data/models/meal_model.dart';
import 'package:gymify/modules/exercises/domain/parameters/get_exercises_by_date.dart';
import 'package:gymify/modules/exercises/domain/parameters/get_exercises_parameters.dart';
import 'package:gymify/modules/exercises/domain/parameters/get_meal_parameters.dart';

class ExercisesRemoteDataSourceImp extends ExercisesDataSource {
  @override
  Future<List<ExercisesModel>> getExercisesToday() async {
    AppResponse response = await ApiServices().get(
      ApisUrls().getExercisesToDay,
    );
    return response.toList((json) => ExercisesModel.fromJson(json));
  }

  @override
  Future<List<ExercisesModel>> getExercisesWeek(
    GetExercisesParameters parameters,
  ) async {
    AppResponse response = await ApiServices().get(
      ApisUrls().getExercisesWeek(parameters.day),
    );
    return (response.data["data"]["exercises"] as List)
        .map((e) => ExercisesModel.fromJson(e))
        .toList();
  }

  @override
  Future<List<ExercisesModel>> getExercisesMonth(
    GetExercisesByDate parameters,
  ) async {
    AppResponse response = await ApiServices().get(
      ApisUrls().getExercisesDate(parameters.date),
    );
    return (response.data["data"]["exercises"] as List)
        .map((e) => ExercisesModel.fromJson(e))
        .toList();
  }

  @override
  Future<MealModel> getMeal(GetMealParameters parameters) async {
    AppResponse response = await ApiServices().get(
      ApisUrls().getMeal(parameters.meal),
    );

    return MealModel.fromJson(response.data["data"]);
  }
}
