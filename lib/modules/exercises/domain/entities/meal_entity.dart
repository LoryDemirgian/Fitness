// import 'package:equatable/equatable.dart';

// class MealEntity extends Equatable {
//   final int id;
//   final int categoryId;
//   final String name;
//   final String? description;
//   final double calories;
//   final double protein;
//   final double carbs;
//   final double fat;

//   const MealEntity({
//     required this.id,
//     required this.categoryId,
//     required this.name,
//     this.description,
//     required this.calories,
//     required this.protein,
//     required this.carbs,
//     required this.fat,
//   });

//   @override
//   List<Object?> get props => [
//     id,
//     categoryId,
//     name,
//     description,
//     calories,
//     protein,
//     carbs,
//     fat,
//   ];
// }

import 'package:equatable/equatable.dart';

class MealEntity extends Equatable {
  final int id;
  final String title;
  final String preparationMethod;
  final DateTime day;
  final String time;
  final List<MealItemEntity> items;

  const MealEntity({
    required this.id,
    required this.title,
    required this.preparationMethod,
    required this.day,
    required this.time,
    required this.items,
  });
  @override
  List<Object?> get props => [id, title, preparationMethod, day, time, items];
}

class MealItemEntity extends Equatable {
  final int id;
  final String name;
  final String amount;
  final int calories;
  final int protein;
  final int carbs;
  final int fat;

  const MealItemEntity({
    required this.id,
    required this.name,
    required this.amount,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
  });
  @override
  List<Object?> get props => [id, name, amount, calories, protein, carbs, fat];
}
