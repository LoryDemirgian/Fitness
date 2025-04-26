
import 'package:go_router/go_router.dart';
import '../screens/resetpassword_screen.dart';

class ResetPasswordRoute {
  static const String name = '/resetpassword';

  static GoRoute route = GoRoute(
    path: name,

    builder: (context, state) => ResetPasswordScreen(),
  );
}