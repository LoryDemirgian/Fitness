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
      0.19, // 19%
      1.0, // 100%
    ],
    colors: [
      AppColors.gradientColor1,
      AppColors.gradientColor2,
      AppColors.gradientColor3,
    ],
  );
}
