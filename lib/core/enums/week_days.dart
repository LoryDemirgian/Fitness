import 'package:easy_localization/easy_localization.dart';
import 'package:gymify/generated/locale_keys.g.dart';

enum WeekDays {
  sunday,
  monday,
  tuesday,
  wednesday,
  thursday,
  friday,
  saturday;

  int get indexDay => switch (this) {
    WeekDays.sunday => 0,
    WeekDays.monday => 1,
    WeekDays.tuesday => 2,
    WeekDays.wednesday => 3,
    WeekDays.thursday => 4,
    WeekDays.friday => 5,
    WeekDays.saturday => 6,
  };

  String get day => switch (this) {
    WeekDays.sunday => LocaleKeys.weekdaySunday.tr(),
    WeekDays.monday => LocaleKeys.weekdayMonday.tr(),
    WeekDays.tuesday => LocaleKeys.weekdayTuesday.tr(),
    WeekDays.wednesday => LocaleKeys.weekdayWednesday.tr(),
    WeekDays.thursday => LocaleKeys.weekdayThursday.tr(),
    WeekDays.friday => LocaleKeys.weekdayFriday.tr(),
    WeekDays.saturday => LocaleKeys.weekdaySaturday.tr(),
  };
}

extension WeekDaysExtension on WeekDays {
  String get displayName {
    return day;
  }
}

extension WeekDayExtension on WeekDays {
  static WeekDays getDay(int index) {
    switch (index) {
      case 0:
        return WeekDays.sunday;
      case 1:
        return WeekDays.monday;
      case 2:
        return WeekDays.tuesday;
      case 3:
        return WeekDays.wednesday;
      case 4:
        return WeekDays.thursday;
      case 5:
        return WeekDays.friday;
      case 6:
        return WeekDays.saturday;
      default:
        return WeekDays.friday; // fallback
    }
  }
}
