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
  final String? Function(String?)? validator; // Add validator parameter
  final bool isFormField; // Add this to distinguish between TextField and TextFormField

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
    this.validator,
    this.isFormField = false, // Default to false for backward compatibility
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (isFormField) {
      return TextFormField(
        controller: controller,
        obscureText: isPassword,
        keyboardType: keyboardType,
        onChanged: onChanged,
        enabled: enabled,
        maxLines: maxLines ?? 1,
        minLines: minLines,
        validator: validator,
        decoration: _buildInputDecoration(context),
      );
    }

    return TextField(
      controller: controller,
      obscureText: isPassword,
      keyboardType: keyboardType,
      onChanged: onChanged,
      enabled: enabled,
      maxLines: maxLines ?? 1,
      minLines: minLines,
      decoration: _buildInputDecoration(context),
    );
  }

  InputDecoration _buildInputDecoration(BuildContext context) {
    return InputDecoration(
      filled: true,
      fillColor: fillColor ?? Colors.white,
      hintText: hintText,
      hintStyle: hintStyle ??
          Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: Colors.black,
            fontSize: 18.sp,
          ),
      contentPadding: contentPadding ?? EdgeInsets.symmetric(vertical: 20, horizontal: 15),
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
      errorMaxLines: 2, // Add this to prevent overflow of error messages
    );
  }
}