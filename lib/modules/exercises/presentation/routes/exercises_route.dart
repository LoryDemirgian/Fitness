import 'package:go_router/go_router.dart';
import 'package:gymify/modules/exercises/presentation/screens/exercises_screen.dart';

class ExercisesRoute {
  static const name = "/exercises-route";
  static GoRoute route = GoRoute(
    path: name,
    name: name,
    builder: (context, state) => ExercisesScreen(),
  );
}
