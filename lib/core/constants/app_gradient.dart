import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Define this class for all gradient that can be used in the application
/// You can define [Gradient] , [LinearGradient] in the following way:
///
/// static const LinearGradient gradientName = LinearGradient(
///     colors: [_gradentColors],
///     begin: Alignment.bottomCenter,
///     end: Alignment.bottomLeft,
///   );

class AppGradient {
  // TODO: customize your gradents
  static const LinearGradient gradientName = LinearGradient(
    colors: [AppColors.black, AppColors.white],
    begin: Alignment.bottomCenter,
    end: Alignment.bottomLeft,
  );

  static const LinearGradient imageGradient = LinearGradient(
    begin: Alignment.topLeft, // or any direction
    end: Alignment.bottomRight,

    stops: [
      0.0, // 0%
      0.13, // 19%
      0.25,
      0.5,
      0.75,
      1,
    ],
    colors: [
      AppColors.gradientColor1,
      AppColors.gradientColor2,
      AppColors.gradientColor3,
      AppColors.gradientColor4,
      AppColors.gradientColor5,
      AppColors.gradientColor6,
    ],
  );

  static const LinearGradient textGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [AppColors.textGradientColor1, AppColors.textGradientColor2],
  );
}
