import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:gymify/core/enums/meals.dart';
import 'package:gymify/modules/exercises/presentation/routes/meal_route.dart';

class MealPlanTab extends StatelessWidget {
  const MealPlanTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: Meals.values.length,
      itemBuilder:
          (context, index) => Padding(
            padding: const EdgeInsets.all(8.0),
            child: GestureDetector(
              onTap:
                  () => context.pushNamed(
                    MealRoute.name,
                    extra: Meals.values[index],
                  ),
              child: Container(
                width: 392.w,
                height: 145.h,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: AssetImage(Meals.values[index].image),
                  ),
                ),
                child: Center(
                  child: Text(
                    Meals.values[index].displayName,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium!.copyWith(fontSize: 25.sp),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ),
    );
  }
}
