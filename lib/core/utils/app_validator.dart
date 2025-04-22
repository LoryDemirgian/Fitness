import 'package:flutter/material.dart';

class AppValidator {
  // Validates a phone number
  static String? phoneValidator(String? value) {
    if (value == null || value.isEmpty) return "Empty try to add data";
    if (!(RegExp(r'^\+?[0-9]{6,}$').hasMatch(value))) {
      return "Invalid Phone";
    }
    return null; // Return null if the value is valid
  }

  // Validates a name
  static String? nameValidator(String? value) {
    if (value == null || value.isEmpty) return "Empty try to add data";
    if ((value.length < 5)) return "Invalid Length";
    return null; // Return null if the value is valid
  }

  // Validates a password
  static String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) return "Empty try to add data";
    if ((value.length < 6)) return "Invalid Length";
    return null; // Return null if the value is valid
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

  static String? otpValidator(String? value, {int length = 6}) {
    if (value == null || value.isEmpty) return "OTP cannot be empty";
    if (!RegExp(r'^[0-9]+$').hasMatch(value)) return "OTP must contain only numbers";
    if (value.length != length) return "OTP must be $length digits";
    return null;
  }
}
