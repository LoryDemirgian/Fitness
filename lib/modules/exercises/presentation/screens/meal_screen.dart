import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gymify/core/constants/app_colors.dart';
import 'package:gymify/core/core_component/failure_component.dart';
import 'package:gymify/core/core_component/loading_component.dart';
import 'package:gymify/core/enums/ingredient.dart';
import 'package:gymify/core/enums/meals.dart';
import 'package:gymify/core/services/service_locator.dart';
import 'package:gymify/core/utils/base_state.dart';
import 'package:gymify/modules/exercises/domain/entities/meal_entity.dart';
import 'package:gymify/modules/exercises/presentation/blocs/meals_bloc.dart/meals_bloc.dart';

class MealScreen extends StatelessWidget {
  final Meals meal;
  const MealScreen({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: BlocBuilder<MealsBloc, BaseState<MealEntity>>(
        bloc: sl<MealsBloc>()..add(GetMealsEvent(meal: meal.name)),
        builder: (context, state) {
          if (state.isError) {
            return FailureComponent(failure: state.failure);
          } else if (state.isLoading) {
            return LoadingComponent();
          } else if (state.isSuccess) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Text(
                    state.data!.title,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  Container(
                    height: 49.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: AppColors.primary,
                    ),
                    child: Row(
                      children: List.generate(
                        IngredientField.values.length,
                        (index) => Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            IngredientField.values[index].displayName,
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium!.copyWith(fontSize: 15.sp),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),

                  Expanded(
                    child: ListView.builder(
                      itemCount: state.data!.items.length,
                      itemBuilder:
                          (context, index) =>
                              MealItem(item: state.data!.items[index]),
                    ),
                  ),

                  // Text()
                ],
              ),
            );
          }
          return SizedBox();
        },
      ),
    );
  }
}

class MealItem extends StatelessWidget {
  final MealItemEntity item;
  const MealItem({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 49.h,
      decoration: BoxDecoration(
        border: Border.all(width: 0.4),
        borderRadius: BorderRadius.circular(8),
        color: AppColors.primaryOpacityColor[50],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(item.name, style: Theme.of(context).textTheme.bodyLarge),
          Text(item.amount, style: Theme.of(context).textTheme.bodyLarge),
          Text(
            item.calories.toString(),
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          Text(
            item.protein.toString(),
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          Text(
            item.carbs.toString(),
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          Text(
            item.fat.toString(),
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ],
      ),
    );
  }
}
