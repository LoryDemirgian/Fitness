import 'package:go_router/go_router.dart';
import 'package:gymify/modules/auth/presentation/screens/intro_screen.dart';

class IntroRoute {
  static const name = "/intro";
  static GoRoute route = GoRoute(
    path: name,
    name: name,
    builder: (context, state) => IntroScreen(),
  );
}
