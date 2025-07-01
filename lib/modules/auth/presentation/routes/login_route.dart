import 'package:go_router/go_router.dart';
import 'package:gymify/modules/auth/presentation/screens/login_screen.dart';

class LoginRoute {
  static const name = "/login";
  static GoRoute route = GoRoute(
    path: name,
    name: name,
    builder: (context, state) => LoginScreen(),
  );
}
