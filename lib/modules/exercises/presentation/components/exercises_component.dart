import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gymify/core/constants/app_colors.dart';
import 'package:gymify/core/constants/app_shadow.dart';
import 'package:gymify/generated/locale_keys.g.dart';
import 'package:gymify/modules/exercises/domain/entities/exercises_entity.dart';

class ExercisesComponent extends StatelessWidget {
  final ExercisesEntity exercise;
  const ExercisesComponent({super.key, required this.exercise});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 392.w,
      height: 272.h,
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [AppShadows.excisesShadowComponent],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                exercise.name,
                style: Theme.of(context).textTheme.displayLarge!.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Icon(Icons.timer_sharp),
            ],
          ),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: LocaleKeys.targetMuscle.tr(),
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                TextSpan(
                  text: " : ${exercise.targetMuscle}",
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium!.copyWith(color: AppColors.fontGray),
                ),
              ],
            ),
          ),
          exercise.weight != null
              ? RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: LocaleKeys.weight.tr(),
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    TextSpan(
                      text: " : ${exercise.weight}kg",
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: AppColors.fontGray,
                      ),
                    ),
                  ],
                ),
              )
              : SizedBox(),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: LocaleKeys.reps.tr(),
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                TextSpan(
                  text: " : ${exercise.repetitions}",
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium!.copyWith(color: AppColors.fontGray),
                ),
              ],
            ),
          ),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: LocaleKeys.restTimeBetweenSets.tr(),
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                TextSpan(
                  text: " : ${exercise.restBetweenSets}",
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium!.copyWith(color: AppColors.fontGray),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
