import 'package:easy_localization/easy_localization.dart';
import 'package:gymify/generated/locale_keys.g.dart';

enum ServiceType { evaluation, previousResults, certification }

extension ServiceTypeName on ServiceType {
  String get name {
    switch (this) {
      case ServiceType.previousResults:
        return LocaleKeys.previousResults.tr();
      case ServiceType.evaluation:
        return LocaleKeys.evaluation.tr();
      case ServiceType.certification:
        return LocaleKeys.certification.tr();
    }
  }
}
