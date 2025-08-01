import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gymify/core/constants/app_colors.dart';
import 'package:gymify/core/constants/app_shadow.dart';
import 'package:gymify/modules/users/domain/entities/users_entity.dart';
import 'package:gymify/modules/users/presentation/components/favorite_button.dart';

class UsersItemComponent extends StatelessWidget {
  final UsersEntity user;
  const UsersItemComponent({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(width: 0.2, color: AppColors.grey3),
        boxShadow: [AppShadows.topComponentShadow],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            children: [
              Text(user.name, style: Theme.of(context).textTheme.bodyLarge),
              Spacer(),
              Padding(
                padding: const EdgeInsets.all(4.0),
                child: FavoriteButton(isFavorite: false, onTap: () {}),
              ),
            ],
          ),

          (user.rate / 10).toDouble().round() != 0
              ? Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ...List.generate(
                    (user.rate / 10).toDouble().round(),
                    (index) => Row(
                      mainAxisAlignment: MainAxisAlignment.start,

                      children: [
                        Icon(Icons.star, color: AppColors.yellow, size: 18.sp),
                      ],
                    ),
                  ),
                  Text(
                    user.rate.toString(),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              )
              : Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: 5.w),
                  Icon(Icons.star, color: AppColors.yellow, size: 18.sp),
                  SizedBox(width: 10.w),
                ],
              ),
        ],
      ),
    );
  }
}
