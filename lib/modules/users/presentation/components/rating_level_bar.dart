
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gymify/core/constants/app_colors.dart';

class RatingLevelBar extends StatelessWidget {
  const RatingLevelBar({
    super.key,
    this.maxWidth = 150,
    this.barHeight = 8,
    this.spacing = 8,
  });

  final double maxWidth;

  final double barHeight;

  final double spacing;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (int i = 5; i > 0; i--)
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(i.toString(), style: Theme.of(context).textTheme.bodyLarge),
              Icon(Icons.star, color: AppColors.yellow),
              Container(
                width: (MediaQuery.sizeOf(context).width * 0.09) * i,
                height: 6.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
      ],
    );
  }
}
