import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gymify/core/constants/app_colors.dart';

class FavoriteButton extends StatelessWidget {
  final void Function()? onTap;
  final bool isFavorite;
  const FavoriteButton({
    super.key,
    required this.onTap,
    required this.isFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 24.w,
        height: 24.h,
        decoration: ShapeDecoration(
          shape: CircleBorder(),
          color: const Color.fromARGB(53, 27, 30, 40),
        ),
        child: Center(
          child: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border_outlined,
            size: 14.sp,
            color: isFavorite ? AppColors.favoriteRedColor : AppColors.white,
          ),
        ),
      ),
    );
  }
}
