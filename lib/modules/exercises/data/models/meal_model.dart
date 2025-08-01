import 'package:gymify/modules/exercises/domain/entities/meal_entity.dart';

// class MealModel extends MealEntity {
//   const MealModel({
//     required super.id,
//     required super.categoryId,
//     required super.name,
//     required super.calories,
//     required super.protein,
//     required super.carbs,
//     required super.fat,
//     super.description,
//   });
//   factory MealModel.fromJson(Map<String, dynamic> json) {
//     return MealModel(
//       id: json['id'],
//       categoryId: json['category_id'],
//       name: json['name'],
//       description: json['description'],
//       calories: (json['calories'] as num).toDouble(),
//       protein: (json['protein'] as num).toDouble(),
//       carbs: (json['carbs'] as num).toDouble(),
//       fat: (json['fat'] as num).toDouble(),
//     );
//   }
// }

class MealModel extends MealEntity {
  const MealModel({
    required super.id,
    required super.title,
    required super.preparationMethod,
    required super.day,
    required super.time,
    required super.items,
  });

  factory MealModel.fromJson(Map<String, dynamic> json) {
    return MealModel(
      id: json['id'],
      title: json['title'],
      preparationMethod: json['preparation_method'],
      day: DateTime.parse(json['day']),
      time: json['time'],
      items:
          (json['items'] as List<dynamic>)
              .map((item) => MealItemModel.fromJson(item))
              .toList(),
    );
  }
}

class MealItemModel extends MealItemEntity {
  const MealItemModel({
    required super.id,
    required super.name,
    required super.amount,
    required super.calories,
    required super.protein,
    required super.carbs,
    required super.fat,
  });
  factory MealItemModel.fromJson(Map<String, dynamic> json) {
    return MealItemModel(
      id: json['id'],
      name: json['name'],
      amount: json['amount'],
      calories: json['calories'],
      protein: json['protein'],
      carbs: json['carbs'],
      fat: json['fat'],
    );
  }
}
