import 'package:easy_localization/easy_localization.dart';
import 'package:gymify/generated/locale_keys.g.dart';

enum ExercisesFilter { today, week, month, mealPlane }

extension DateFilterName on ExercisesFilter {
  String get displayName {
    switch (this) {
      case ExercisesFilter.today:
        return LocaleKeys.today.tr();
      case ExercisesFilter.week:
        return LocaleKeys.week.tr();
      case ExercisesFilter.month:
        return LocaleKeys.month.tr();
      case ExercisesFilter.mealPlane:
        return LocaleKeys.mealPlan.tr();
    }
  }
}
