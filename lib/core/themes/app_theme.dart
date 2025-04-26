import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gymify/core/constants/app_colors.dart';

class AppTheme {
  static AppTheme? _instance;
  AppTheme._();
  factory AppTheme() => _instance ??= AppTheme._();

  static const String _fontFamily = 'InknutAntiqua'; // Updated font family

  // Define the default input decoration as a getter
  InputDecoration get defaultInputDecoration => InputDecoration(
    filled: true,
    fillColor: Colors.white,
    contentPadding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.h),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(30.r),
      borderSide: BorderSide.none,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(30.r),
      borderSide: BorderSide(color: Colors.white, width: 2.0.w),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(30.r),
      borderSide: BorderSide(color: AppColors.black, width: 2.0.w),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(30.r),
      borderSide: BorderSide(color: Colors.black, width: 2.0.w),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(30.r),
      borderSide: BorderSide(color: Colors.black, width: 2.0.w),
    ),
    errorMaxLines: 2,
    errorStyle: TextStyle(fontSize: 12.sp, color: Colors.black),
    isDense: true,
    hintStyle: TextStyle(
      color: AppColors.black,
      fontSize: 18.sp,
      fontWeight: FontWeight.w500,
      fontFamily: _fontFamily,
    ),
  );

  final lightTheme = ThemeData.light().copyWith(
    primaryColor: AppColors.black,
    brightness: Brightness.light,
    textTheme: TextTheme(
      // Display Styles
      displayLarge: TextStyle(
        fontSize: 20.sp,
        fontWeight: FontWeight.w600, // SemiBold
        color: AppColors.black,
        fontFamily: _fontFamily,
      ),
      displayMedium: TextStyle(
        fontSize: 16.sp,
        color: AppColors.changeSpeedDescription,
        fontFamily: _fontFamily,
        fontWeight: FontWeight.w500, // Medium
      ),
      displaySmall: TextStyle(
        fontSize: 17.sp,
        color: AppColors.fontLiteBlackColor,
        fontFamily: _fontFamily,
        fontWeight: FontWeight.w400, // Regular
      ),

      // Headline Styles
      headlineLarge: TextStyle(
        fontSize: 17.sp,
        fontWeight: FontWeight.w700, // Bold
        color: AppColors.subscribeNow,
        fontFamily: _fontFamily,
      ),
      headlineMedium: TextStyle(
        fontSize: 24.sp,
        fontWeight: FontWeight.w600, // SemiBold
        color: AppColors.fontLiteBlackColor,
        fontFamily: _fontFamily,
      ),
      headlineSmall: TextStyle(
        fontSize: 22.sp,
        fontWeight: FontWeight.w700, // Bold
        color: AppColors.loginFontColor,
        fontFamily: _fontFamily,
      ),

      // Label Styles
      labelLarge: TextStyle(
        fontSize: 18.sp,
        fontWeight: FontWeight.w600, // SemiBold
        color: AppColors.fontLiteBlackColor,
        fontFamily: _fontFamily,
      ),
      labelMedium: TextStyle(
        fontSize: 16.sp,
        color: AppColors.servicesItemDescriptionFontColor,
        fontWeight: FontWeight.w500, // Medium
        fontFamily: _fontFamily,
      ),
      labelSmall: TextStyle(
        fontSize: 14.sp,
        color: AppColors.blueForFontBalanceComponent,
        fontWeight: FontWeight.w500, // Medium
        fontFamily: _fontFamily,
      ),

      // Title Styles
      titleLarge: TextStyle(
        fontSize: 22.sp,
        fontWeight: FontWeight.w500, // Medium
        color: AppColors.servicesItemFontColor,
        fontFamily: _fontFamily,
      ),
      titleMedium: TextStyle(
        fontSize: 20.sp,
        fontWeight: FontWeight.w500, // Medium
        color: AppColors.fontLiteBlackColor,
        fontFamily: _fontFamily,
      ),
      titleSmall: TextStyle(
        fontSize: 15.sp,
        color: AppColors.fontLiteBlackColor,
        fontWeight: FontWeight.w600, // SemiBold
        fontFamily: _fontFamily,
      ),

      // Body Styles
      bodyLarge: TextStyle(
        fontSize: 16.sp,
        color: AppColors.fontLiteBlackColor,
        fontWeight: FontWeight.w600, // SemiBold
        fontFamily: _fontFamily,
      ),
      bodyMedium: TextStyle(
        fontSize: 14.sp,
        color: AppColors.fontLiteBlackColor,
        fontWeight: FontWeight.w500, // Medium
        fontFamily: _fontFamily,
      ),
      bodySmall: TextStyle(
        fontSize: 12.sp,
        color: AppColors.fontLiteBlackColor,
        fontWeight: FontWeight.w500, // Medium
        fontFamily: _fontFamily,
      ),
    ),
    // Other Theme Properties
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 0,
      iconTheme: const IconThemeData(color: AppColors.black),
      toolbarTextStyle: TextStyle(
        color: AppColors.black,
        fontSize: 14.sp,
        fontWeight: FontWeight.w700, // Bold
        fontFamily: _fontFamily,
      ),
    ),

    scaffoldBackgroundColor: AppColors.white,
/////////////////////////////////
/////here you can edit for textField 
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: TextStyle(
        color: AppColors.hintColor,
        fontFamily: _fontFamily,
        fontSize: 18.sp,
        fontWeight: FontWeight.w500, // Medium
      ),

      // ... other input decoration properties
    ),

    buttonTheme: const ButtonThemeData(buttonColor: AppColors.green),

    snackBarTheme: SnackBarThemeData(
      contentTextStyle: TextStyle(
        color: AppColors.white,
        fontFamily: _fontFamily,
      ),
    ),
  );
}
