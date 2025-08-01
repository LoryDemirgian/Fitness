import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gymify/core/constants/app_colors.dart';
import 'package:gymify/core/enums/user_enum.dart';

class FilterComponent extends StatefulWidget {
  final void Function(int) index;
  final List<dynamic> title;

  const FilterComponent({super.key, required this.index, required this.title});

  @override
  State<FilterComponent> createState() => _FilterComponentState();
}

class _FilterComponentState extends State<FilterComponent> {
  int selectedIndex = 0;
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(
          widget.title.length,
          (index) => Padding(
            padding: EdgeInsets.symmetric(horizontal: 3.0.r),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  widget.index(index);
                  selectedIndex = index;
                });
              },
              child: Container(
                padding: EdgeInsets.all(10),
                height: 48.h,
                width: 100.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50.r),
                  color:
                      selectedIndex == index
                          ? AppColors.primary
                          : AppColors.serviceTypeColor,
                ),
                child: Center(
                  child: Text(
                    widget.title[index],
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      color:
                          selectedIndex != index
                              ? AppColors.serviceFontTypeColor
                              : AppColors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
