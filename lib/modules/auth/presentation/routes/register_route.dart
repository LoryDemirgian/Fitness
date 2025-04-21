import 'package:go_router/go_router.dart';
//
import '../screens/signup.dart';


class SignUpRoute {
  static const String name = '/signup';

  static GoRoute route = GoRoute(
    path: name,

    builder: (context, state) => SignUpScreen(),
  );
}
