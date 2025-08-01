import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gymify/core/constants/app_colors.dart';

class AppTheme {
  static AppTheme? _instance;
  AppTheme._();
  factory AppTheme() => _instance ??= AppTheme._();

  static const String _fontFamily = 'Roboto '; // Updated font family

  final lightTheme = ThemeData.light().copyWith(
    primaryColorLight: AppColors.primary,
    brightness: Brightness.light,
    primaryColor: AppColors.primary,
    textTheme: TextTheme(
      displayLarge: TextStyle(
        fontSize: 20.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.black,
        fontFamily: _fontFamily,
      ),
      displayMedium: TextStyle(
        fontSize: 16.sp,
        color: AppColors.blackAccent,
        fontFamily: _fontFamily,
        fontWeight: FontWeight.w500,
      ),
      displaySmall: TextStyle(
        fontSize: 17.sp,
        color: AppColors.fontLiteBlackColor,
        fontFamily: _fontFamily,
      ),
      headlineLarge: TextStyle(
        fontSize: 17.sp,
        fontWeight: FontWeight.bold,
        color: AppColors.black,
        fontFamily: _fontFamily,
      ),
      headlineMedium: TextStyle(
        fontSize: 24.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.black,
        fontFamily: _fontFamily,
      ),
      headlineSmall: TextStyle(
        fontSize: 20.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.black,
        fontFamily: _fontFamily,
      ),

      ///
      labelLarge: TextStyle(
        fontSize: 18.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.fontLiteBlackColor,
        fontFamily: _fontFamily,
      ), // in dialog
      labelMedium: TextStyle(
        fontSize: 15.sp,
        color: AppColors.black,
        fontWeight: FontWeight.w500,
        fontFamily: _fontFamily,
      ),

      ///
      labelSmall: TextStyle(
        fontSize: 14.sp,
        color: AppColors.black,
        fontWeight: FontWeight.w500,
        fontFamily: _fontFamily,
      ),
      titleLarge: TextStyle(
        fontSize: 22.sp,
        fontWeight: FontWeight.w500,
        color: AppColors.black,
        fontFamily: _fontFamily,
      ),
      titleMedium: TextStyle(
        fontSize: 20.sp,
        fontWeight: FontWeight.w500,
        color: AppColors.black,
        fontFamily: _fontFamily,
      ),
      titleSmall: TextStyle(
        fontSize: 18.sp,
        color: AppColors.black,
        fontWeight: FontWeight.w600,
        fontFamily: _fontFamily,
      ),
      bodyLarge: TextStyle(
        fontSize: 16.sp,
        color: AppColors.black,
        fontWeight: FontWeight.w600,
        fontFamily: _fontFamily,
      ),
      bodyMedium: TextStyle(
        fontSize: 14.sp,
        color: AppColors.white,
        fontWeight: FontWeight.w700,
        fontFamily: _fontFamily,
      ),
      bodySmall: TextStyle(
        fontSize: 12.sp,
        color: AppColors.black,
        fontWeight: FontWeight.w500,
        fontFamily: _fontFamily,
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 0,
      iconTheme: const IconThemeData(color: AppColors.black),
      toolbarTextStyle: TextStyle(
        color: AppColors.black,
        fontSize: 14.sp,
        fontWeight: FontWeight.bold,
      ),
    ),
    scaffoldBackgroundColor: AppColors.white,
    inputDecorationTheme: const InputDecorationTheme(
      iconColor: AppColors.darkGrey,
      hintStyle: TextStyle(
        color: AppColors.black,
        fontFamily: _fontFamily,
        fontSize: 14,

        fontWeight: FontWeight.w500,
      ),
      suffixIconColor: AppColors.black,
      prefixIconColor: AppColors.black,
      filled: true,
      fillColor: AppColors.white,
      focusColor: AppColors.black,
      border: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.textFormFiledBorder),
        borderRadius: BorderRadius.all(Radius.circular(30)),
      ),

      labelStyle: TextStyle(color: AppColors.green),
      errorStyle: TextStyle(color: AppColors.red),
      counterStyle: TextStyle(color: AppColors.black),
      isDense: true,
      helperStyle: TextStyle(color: AppColors.black),
      suffixStyle: TextStyle(color: AppColors.black),
      prefixStyle: TextStyle(color: AppColors.black),
    ),
    buttonTheme: const ButtonThemeData(buttonColor: AppColors.green),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.primary.withOpacity(0.8),
      contentTextStyle: const TextStyle(color: AppColors.white),
      actionTextColor: AppColors.white,
    ),
  );
}



























































































