import 'package:gymify/modules/auth/presentation/routes/forgotpassword_route.dart';
import 'package:gymify/modules/auth/presentation/routes/home_route.dart';
import 'package:gymify/modules/auth/presentation/routes/register_route.dart';
import 'package:go_router/go_router.dart';
import '../../modules/auth/presentation/routes/intro_route.dart';
import '../../modules/auth/presentation/routes/resetpassword_route.dart';
import '../../modules/auth/presentation/routes/verifyotp_route.dart';
import '../../modules/auth/presentation/screens/home_Screen.dart';

/// The [AppRoutes] class defines a static router instance of the GoRouter class,
/// which is a routing solution commonly used in Flutter applications
/// It manages the navigation flow between different screens or pages.
/// The routes parameter specifies the available routes in the application.
/// By commenting out the class, you disable the routing functionality,
/// making it impossible to navigate between screens/pages.
///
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
    initialLocation: SignUpRoute.name,

    // TODO: add pages route here
    routes: [
      IntroRoute.route,
      SignUpRoute.route,
      VerifyOtpScreenRoute.route,
      ForgotpasswordRoute.route,
      ResetPasswordRoute.route,
      HomeRoute.route,


    ],
  );
}
