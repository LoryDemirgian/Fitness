import 'package:easy_localization/easy_localization.dart';
import 'package:gymify/core/paths/images_paths.dart';
import 'package:gymify/generated/locale_keys.g.dart';

enum Meals { breakfast, dinner, lunch, snack }

extension MealImages on Meals {
  String get image {
    switch (this) {
      case Meals.breakfast:
        return ImagesPaths.breakfast;
      case Meals.dinner:
        return ImagesPaths.dinner;
      case Meals.lunch:
        return ImagesPaths.lunch;
      case Meals.snack:
        return ImagesPaths.snack;
    }
  }
}

extension MealsName on Meals {
  String get displayName {
    switch (this) {
      case Meals.breakfast:
        return LocaleKeys.breakfast.tr();
      case Meals.dinner:
        return LocaleKeys.dinner.tr();
      case Meals.lunch:
        return LocaleKeys.lunch.tr();
      case Meals.snack:
        return LocaleKeys.snack.tr();
    }
  }
}
