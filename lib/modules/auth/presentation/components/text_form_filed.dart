import 'package:flutter/material.dart';
import '../../../../core/themes/app_theme.dart'; // Import your AppTheme class

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final bool isPassword;
  final TextInputType? keyboardType;
  final TextStyle? hintStyle;
  final Color? fillColor;
  final EdgeInsetsGeometry? contentPadding;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final Function(String)? onChanged;
  final bool? enabled;
  final int? maxLines;
  final int? minLines;
  final String? Function(String?)? validator;
  final bool isFormField;

  const CustomTextField({
    Key? key,
    required this.controller,
    required this.hintText,
    this.isPassword = false,
    this.keyboardType,
    this.hintStyle,
    this.fillColor,
    this.contentPadding,
    this.suffixIcon,
    this.prefixIcon,
    this.onChanged,
    this.enabled,
    this.maxLines,
    this.minLines,
    this.validator,
    this.isFormField = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeDecoration = AppTheme().defaultInputDecoration; // summon the defaultInputDecoration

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
        decoration: themeDecoration.copyWith(
          hintText: hintText,
          hintStyle: hintStyle ?? themeDecoration.hintStyle,
          fillColor: fillColor ?? themeDecoration.fillColor,
          contentPadding: contentPadding ?? themeDecoration.contentPadding,
          suffixIcon: suffixIcon,
          prefixIcon: prefixIcon,
        ),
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
      decoration: themeDecoration.copyWith(
        hintText: hintText,
        hintStyle: hintStyle ?? themeDecoration.hintStyle,
        fillColor: fillColor ?? themeDecoration.fillColor,
        contentPadding: contentPadding ?? themeDecoration.contentPadding,
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
      ),
    );
  }
}
