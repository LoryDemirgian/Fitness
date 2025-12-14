import 'package:go_router/go_router.dart';
import 'package:gymify/modules/auth/presentation/routes/intro_route.dart';
import 'package:gymify/modules/auth/presentation/routes/login_route.dart';
import 'package:gymify/modules/auth/presentation/routes/register_route.dart';
import 'package:gymify/modules/auth/presentation/routes/verify_code_route.dart';
import 'package:gymify/modules/events/presentation/routes/events_route.dart';
import 'package:gymify/modules/exercises/presentation/routes/exercises_route.dart';
import 'package:gymify/modules/exercises/presentation/routes/meal_route.dart';
import 'package:gymify/modules/home/presentation/routes/home_route.dart';
import 'package:gymify/modules/music/presentation/routes/details_route.dart';
import 'package:gymify/modules/music/presentation/routes/music_route.dart';
import 'package:gymify/modules/users/presentation/routes/user_details_route.dart';
import 'package:gymify/modules/users/presentation/routes/users_route.dart';

/// The [AppRoutes] class defines a static router instance of the GoRouter class,
/// which is a routing solution commonly used in Flutter applications
/// It manages the navigation flow between different screens or pages.
/// The routes parameter specifies the available routes in the application.
/// By commenting out the class, you disable the routing functionality,
/// making it impossible to navigate between screens/pages.
///http://192.168.1.106:8000]
/// define Route class
/// EX: class FeatureRoute {
///  static const String name = '/route';
///  static GoRoute route = GoRoute(
///    path: name,
///    builder: (context, state) => FeaturesScreen(),
///  );
/// }

class AppRoutes {
  static final router = GoRouter(
    initialLocation:  DetailsRoute.name,

    // TODO: add pages route here
    routes: [
      IntroRoute.route,
      LoginRoute.route,
      RegisterRoute.route,
      VerifyCodeRoute.route,
      HomeRoute.route,
      EventsRoute.route,
      UsersRoute.route,
      UserDetailsRoute.route,
      ExercisesRoute.route,
      MusicRoute.route,
      DetailsRoute.route,
      MealRoute.route,
    ],
  );
}
