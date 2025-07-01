import 'package:gymify/core/constants/app_colors.dart';
import 'package:gymify/core/extensions/ui_extensions/app_button_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onTap,
    this.width,
    this.height,
    this.margin,
    this.decoration,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback onTap;
  final EdgeInsets? margin;
  final double? width;
  final double? height;
  final Decoration? decoration;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width ?? 374.w,
        height: height ?? 64.h,

        margin: margin,
        decoration: decoration ?? Theme.of(context).appButtonTheme,
        alignment: Alignment.center,
        child:
            isLoading
                ? CircularProgressIndicator(color: AppColors.white)
                : Text(
                  label,
                  style: Theme.of(context).textTheme.displayLarge!.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
      ),
    );
  }
}
