import 'package:go_router/go_router.dart';
import 'package:gymify/modules/users/presentation/screens/users_screen.dart';

class UsersRoute {
  static const name = "/users";
  static GoRoute route = GoRoute(
    path: name,
    name: name,
    builder: (context, state) => UsersScreen(),
  );
}
