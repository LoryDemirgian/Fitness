import 'package:equatable/equatable.dart';

class ExercisesEntity extends Equatable {
  final int id;
  final String name;
  final int duration;
  final String targetMuscle;
  final int sets;
  final String? weight;
  final int repetitions;
  final int restBetweenSets;
  final String scheduledDate;

  const ExercisesEntity({
    required this.id,
    required this.name,
    required this.duration,
    required this.repetitions,
    required this.restBetweenSets,
    required this.sets,
    required this.targetMuscle,
    required this.scheduledDate,
    this.weight,
  });
  @override
  List<Object?> get props => [
    id,
    name,
    duration,
    repetitions,
    restBetweenSets,
    sets,
    targetMuscle,
    scheduledDate,
    weight,
  ];
}
