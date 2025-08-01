import 'package:easy_localization/easy_localization.dart';
import 'package:gymify/generated/locale_keys.g.dart';

enum IngredientField { ingredients, amount, calories, protein, carbs, fat }

extension IngredientName on IngredientField {
  String get displayName {
    switch (this) {
      case IngredientField.protein:
        return LocaleKeys.protein.tr();
      case IngredientField.ingredients:
        return LocaleKeys.ingredients.tr();
      case IngredientField.amount:
        return LocaleKeys.amount.tr();
      case IngredientField.calories:
        return LocaleKeys.calories.tr();
      case IngredientField.carbs:
        return LocaleKeys.carbs.tr();
      case IngredientField.fat:
        return LocaleKeys.fat.tr();
    }
  }
}
