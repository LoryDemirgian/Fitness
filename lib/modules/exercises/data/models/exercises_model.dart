import 'package:gymify/modules/exercises/domain/entities/exercises_entity.dart';

class ExercisesModel extends ExercisesEntity {
  const ExercisesModel({
    required super.id,
    required super.name,
    required super.duration,
    required super.repetitions,
    required super.restBetweenSets,
    required super.sets,
    required super.targetMuscle,
    required super.scheduledDate,
    super.weight,
  });

  factory ExercisesModel.fromJson(Map<String, dynamic> json) {
    return ExercisesModel(
      id: json["id"] ?? json["exercise_id"],
      name: json["name"],
      duration: json["duration"],
      repetitions: json["repetitions"],
      restBetweenSets: json["rest_between_sets"],
      sets: json["sets"],
      targetMuscle: json["target_muscle"],
      weight: json["weight"] ?? "",
      scheduledDate: json["scheduled_date"],
    );
  }
}
