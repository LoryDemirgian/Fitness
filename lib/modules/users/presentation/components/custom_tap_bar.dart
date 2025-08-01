import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gymify/core/constants/app_colors.dart';
import 'package:gymify/core/constants/app_shadow.dart';
import 'package:gymify/core/enums/service_type.dart';

class CustomTabBar extends StatefulWidget {
  final void Function(int) onTap;
  const CustomTabBar({super.key, required this.onTap});

  @override
  State<CustomTabBar> createState() => _CustomTabBarState();
}

class _CustomTabBarState extends State<CustomTabBar> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30.r),
        color: AppColors.tabBarColor,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(
          ServiceType.values.length,
          (index) => GestureDetector(
            onTap: () {
              setState(() {
                widget.onTap(index);
                selectedIndex = index;
              });
            },
            child:
                selectedIndex == index
                    ? Container(
                      padding: EdgeInsets.all(10),
                      height: 49.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30.r),
                        color: AppColors.primary,
                        boxShadow: [AppShadows.tabBarShadow],
                      ),
                      child: Center(
                        child: Text(
                          ServiceType.values[index].name,
                          style: Theme.of(context).textTheme.labelSmall!
                              .copyWith(color: AppColors.white),
                        ),
                      ),
                    )
                    : Text(
                      ServiceType.values[index].name,
                      style: Theme.of(context).textTheme.labelSmall!.copyWith(
                        fontWeight: FontWeight.normal,
                      ),
                    ),
          ),
        ),
      ),
    );
  }
}
