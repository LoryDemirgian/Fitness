import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/basic.dart' as flutter;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gymify/core/constants/app_colors.dart';
import 'package:gymify/core/constants/app_shadow.dart';
import 'package:gymify/core/enums/week_days.dart';
import 'package:gymify/core/translations/app_local.dart';

class DaysComponent extends StatefulWidget {
  final void Function(String)? selectedDay;
  const DaysComponent({super.key, required this.selectedDay});

  @override
  State<DaysComponent> createState() => _DaysComponentState();
}

class _DaysComponentState extends State<DaysComponent> {
  int selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4),
      height: 80.h,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: flutter.Directionality(
        textDirection: flutter.TextDirection.ltr,
        child: Directionality(
          textDirection:
              AppLocale().isArabic(context)
                  ? TextDirection.rtl
                  : TextDirection.ltr,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(
              WeekDays.values.length,
              (index) => GestureDetector(
                onTap:
                    () => setState(() {
                      selectedIndex = index;
                      widget.selectedDay!(WeekDays.values[index].name);
                    }),
                child: Container(
                  padding: EdgeInsets.all(10.r),
                  height: 67.h,

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(11),
                    color:
                        selectedIndex == index
                            ? AppColors.primary
                            : AppColors.white,
                  ),
                  child: Center(
                    child: Text(
                      WeekDays.values[index].displayName,
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color:
                            selectedIndex == index
                                ? AppColors.white
                                : AppColors.black,
                      ),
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
