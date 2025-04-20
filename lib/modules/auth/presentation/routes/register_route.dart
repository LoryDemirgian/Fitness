import 'package:gymify/modules/auth/presentation/screens/login_screen.dart';
import 'package:go_router/go_router.dart';
//
import '../../../auth/presentation/screens/register_screen.dart';
import '../screens/signup.dart';


class SignUpRoute {
  static const String name = '/signup';

  static GoRoute route = GoRoute(
    path: name,

    builder: (context, state) => SignUpScreen(),
  );
}
