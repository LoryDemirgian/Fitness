import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/*
class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final bool isPassword;
  final TextInputType? keyboardType;
  final TextStyle? hintStyle;
  final Color? fillColor;
  final double? borderRadius;
  final EdgeInsetsGeometry? contentPadding;
  final Color? borderColor;
  final double? borderWidth;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final Function(String)? onChanged;
  final bool? enabled;
  final int? maxLines;
  final int? minLines;

  const CustomTextField({
    Key? key,
    required this.controller,
    required this.hintText,
    this.isPassword = false,
    this.keyboardType,
    this.hintStyle,
    this.fillColor,
    this.borderRadius,
    this.contentPadding,
    this.borderColor,
    this.borderWidth,
    this.suffixIcon,
    this.prefixIcon,
    this.onChanged,
    this.enabled,
    this.maxLines,
    this.minLines,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      keyboardType: keyboardType,
      onChanged: onChanged,
      enabled: enabled,
      maxLines: maxLines ?? 1,
      minLines: minLines,
      decoration: InputDecoration(
        filled: true,
        fillColor: fillColor ?? Colors.white,
        hintText: hintText,
        hintStyle: hintStyle ??
            Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: Colors.black,
              fontSize: 18.sp,
              // fontWeight is already set in theme (w700/Bold)
            ),
        contentPadding: EdgeInsets.symmetric(vertical: 20, horizontal: 15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 30.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 30.0),
          borderSide: BorderSide(
            color: borderColor ?? Colors.white,
            width: borderWidth ?? 2,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 30.0),
          borderSide: BorderSide(
            color: borderColor ?? Colors.white,
            width: borderWidth ?? 2,
          ),
        ),
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
      ),
    );
  }
}*/

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/themes/app_theme.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final bool isPassword;
  final TextInputType? keyboardType;
  final TextStyle? hintStyle;
  final Color? fillColor;
  final double borderRadius;
  final EdgeInsetsGeometry contentPadding;
  final Color? borderColor;
  final double borderWidth;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final Function(String)? onChanged;
  final bool? enabled;
  final int? maxLines;
  final int? minLines;
  final String? Function(String?)? validator;
  final bool isFormField;
  final double width;
  final double height;
  final TextStyle? errorStyle;

  const CustomTextField({
    Key? key,
    required this.controller,
    required this.hintText,
    this.isPassword = false,
    this.keyboardType,
    this.hintStyle,
    this.fillColor = Colors.white,
    this.borderRadius = 30,
    this.contentPadding = const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
    this.borderColor,
    this.borderWidth = 2.0,
    this.suffixIcon,
    this.prefixIcon,
    this.onChanged,
    this.enabled = true,
    this.maxLines = 1,
    this.minLines,
    this.validator,
    this.isFormField = false,
    this.width = 342,
    this.height = 72,
    this.errorStyle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width.w,
      height: height.h,
      child: isFormField
          ? TextFormField(
        controller: controller,
        obscureText: isPassword,
        keyboardType: keyboardType,
        onChanged: onChanged,
        enabled: enabled,
        maxLines: maxLines,
        minLines: minLines,
        validator: validator,
        decoration: _buildInputDecoration(context),
      )
          : TextField(
        controller: controller,
        obscureText: isPassword,
        keyboardType: keyboardType,
        onChanged: onChanged,
        enabled: enabled,
        maxLines: maxLines,
        minLines: minLines,
        decoration: _buildInputDecoration(context),
      ),
    );
  }

  InputDecoration _buildInputDecoration(BuildContext context) {
    final defaultDecoration = AppTheme().defaultInputDecoration;

    return defaultDecoration.copyWith(
      hintText: hintText,
      hintStyle: hintStyle ?? defaultDecoration.hintStyle,
      fillColor: fillColor ?? defaultDecoration.fillColor,
      contentPadding: contentPadding ?? defaultDecoration.contentPadding,
      border: defaultDecoration.border,
      enabledBorder: borderColor != null
          ? OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius.r),
        borderSide: BorderSide(
          color: borderColor!,
          width: borderWidth.w,
        ),
      )
          : defaultDecoration.enabledBorder,
      focusedBorder: borderColor != null
          ? OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius.r),
        borderSide: BorderSide(
          color: borderColor!,
          width: borderWidth.w,
        ),
      )
          : defaultDecoration.focusedBorder,
      suffixIcon: suffixIcon,
      prefixIcon: prefixIcon,
      errorStyle: errorStyle ?? defaultDecoration.errorStyle,
    );
  }
}





