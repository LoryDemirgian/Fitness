import 'package:go_router/go_router.dart';
import '../screens/forgotpassword_screen.dart';



class ForgotpasswordRoute {
  static const String name = '/forgotpassword';

  static GoRoute route = GoRoute(
    path: name,

    builder: (context, state) => ForgotPasswordScreen(),
  );
}