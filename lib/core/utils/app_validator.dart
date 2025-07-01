import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gymify/generated/locale_keys.g.dart';

class AppValidator {
  // Validates a phone number
  static String? phoneValidator(String? value) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.emptyTryToAddData.tr();
    }
    if (!(RegExp(r'^\+?[0-9]{6,}$').hasMatch(value))) {
      return LocaleKeys.invalidPhoneNumber.tr();
    }
    return null; // Return null if the value is valid
  }

  // Validates a name
  static String? nameValidator(String? value) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.emptyTryToAddData.tr();
    }
    if ((value.length < 3)) return LocaleKeys.invalidLength.tr();
    return null; // Return null if the value is valid
  }

  // Validates a password
  static String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.emptyTryToAddData.tr();
    }
    if ((value.length < 4)) return LocaleKeys.invalidLength.tr();
    return null; // Return null if the value is valid
  }

  static String? conformPasswordValidator(
    String? passwordValue,
    String? value,
  ) {
    if (value == null || value.isEmpty) return LocaleKeys.addPasswordFirst.tr();
    if (value != passwordValue) return LocaleKeys.passwordsDoNotMatch.tr();
    return null;
  }

  static String? emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.emptyTryToAddData.tr();
    }
    if (!(RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value))) {
      return LocaleKeys.invalidEmail.tr();
    }
    return null;
  }

  // check form keys validator
  bool checkValidateFormsKeys({
    required List<GlobalKey<FormState>> forms,
    List<bool> successCases = const [],
  }) {
    for (GlobalKey<FormState> form in forms) {
      if (!form.currentState!.validate()) return false;
    }
    return successCases.isEmpty
        ? true
        : successCases.every((element) => element == true);
  }
}
