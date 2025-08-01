import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'app_colors.dart';

/// In this class we will define all the shadows assigned in the application,
/// and the [BoxShadow] will be defined by:
/// static BoxShadow shadowName = const BoxShadow(color: _shadowColor, blurRadius: _blurRadius);

class AppShadows {
  // TODO: customize your Shadow

  static BoxShadow normalShadow = const BoxShadow(
    color: AppColors.black,
    blurRadius: 20,
  );
  static BoxShadow verifyShadow = BoxShadow(
    color: AppColors.verifyShadowColor,
    offset: Offset(5.w, 4.h),
    blurRadius: 4,
    spreadRadius: 3,
  );

  static BoxShadow topComponentShadow = BoxShadow(
    color: AppColors.blackWithOpacity5,
    offset: Offset(0.w, 4.h),
    blurRadius: 4,
    spreadRadius: 0,
  );
  static BoxShadow tabBarShadow = BoxShadow(
    color: AppColors.blackWithOpacity15,
    offset: Offset(0.w, 4.h),
    blurRadius: 4,
    spreadRadius: 0,
  );
  static BoxShadow excisesShadowComponent = BoxShadow(
    color: AppColors.grayWhiteMaterialColor[37]!,
    offset: Offset(0.w, 5.h),
    blurRadius: 15,
    spreadRadius: 0,
  );
  static BoxShadow doctorAppointment = BoxShadow(
    color: AppColors.blackWithOpacity25,
    offset: Offset(0.w, 7.h),
    blurRadius: 4,
    spreadRadius: 0,
  );
}
