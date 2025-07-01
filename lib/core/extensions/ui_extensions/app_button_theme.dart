import 'package:flutter/material.dart';
import 'package:gymify/core/constants/app_colors.dart';

extension AppButtonTheme on ThemeData {
  // TODO: Customize app button decoration properties here

  BoxDecoration get appButtonTheme {
    return BoxDecoration(
      color: primaryColor,
      borderRadius: BorderRadius.circular(37),
    );
  }

  BoxDecoration get loginButtonTheme {
    return BoxDecoration(
      border: Border.all(color: AppColors.white, width: 2),
      borderRadius: BorderRadius.circular(37),
    );
  }
}
