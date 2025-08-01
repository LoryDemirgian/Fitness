import 'package:go_router/go_router.dart';
import 'package:gymify/core/enums/meals.dart';
import 'package:gymify/modules/exercises/presentation/screens/meal_screen.dart';

class MealRoute {
  static const name = "/meal-route";
  static GoRoute route = GoRoute(
    path: name,
    name: name,
    builder: (context, state) {
      final meal = state.extra as Meals;
      return MealScreen(meal: meal);
    },
  );
}
