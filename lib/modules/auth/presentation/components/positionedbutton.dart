import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PositionedButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double? top;
  final double? left;
  final double? width;
  final double? height;
  final Color backgroundColor;
  final double borderRadius;
  final Color textColor;
  final double fontSize;
  final FontWeight fontWeight;

  const PositionedButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.top,
    this.left,
    this.width,
    this.height,
    this.backgroundColor =  const Color(0xFFF612567),
    this.borderRadius = 32,
    this.textColor = Colors.white,
    this.fontSize = 30,
    this.fontWeight = FontWeight.w400,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top?.h ?? 700.h, // Default: 700
      left: left?.w ?? 85.w, // Default: 85
      child: Container(
        width: width?.w ?? 228.w, // Default: 228
        height: height?.h ?? 74.h, // Default: 74
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius.r),
        ),
        child: TextButton(
          onPressed: onPressed,
          child: Text(
            text,
            style: GoogleFonts.inknutAntiqua(
              color: textColor,
              fontSize: fontSize.sp,
              fontWeight: fontWeight,
            ),
          ),
        ),
      ),
    );
  }
}