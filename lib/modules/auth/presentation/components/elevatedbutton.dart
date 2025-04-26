import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomElevatedButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final double? fontSize;
  final FontWeight? fontWeight;
  final double? borderRadius;
  final double? width;
  final double? height;
  final Widget? icon;
  final bool isDisabled;
  final bool isLoading;

  const CustomElevatedButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.fontSize,
    this.fontWeight,
    this.borderRadius,
    this.width,
    this.height,
    this.icon,
    this.isDisabled = false,
    this.isLoading = false, // Default to false

  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? 200.w,  // Default width
      height: height ?? 50.h, // Default height
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: isDisabled || isLoading
              ? Colors.grey
              : backgroundColor ?? const Color(0xFFF612567),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 32),
          ),
          padding: EdgeInsets.zero,
        ),
        onPressed: isDisabled ? null : onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              icon!,
              SizedBox(width: 8.w),
            ],
            Text(
              text,
              style:
                Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: Colors.white,
                  fontSize: fontSize?? 18.sp,
                  fontWeight: fontWeight?? FontWeight.w600,


              ),
            ),
          ],
        ),
      ),
    );
  }
}