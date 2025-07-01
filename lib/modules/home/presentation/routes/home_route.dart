import 'package:go_router/go_router.dart';
import 'package:gymify/modules/home/presentation/screens/home_screen.dart';

class HomeRoute {
  static const name = "/home";
  static GoRoute route = GoRoute(
    path: name,
    name: name,
    builder: (context, state) => HomeScreen(),
  );
}
