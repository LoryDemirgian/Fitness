import 'package:go_router/go_router.dart';
import 'package:gymify/modules/users/domain/entities/users_entity.dart';
import 'package:gymify/modules/users/presentation/screens/user_details_screen.dart';

class UserDetailsRoute {
  static const name = "/userDetails";
  static GoRoute route = GoRoute(
    path: name,
    name: name,
    builder: (context, state) {
      final user = state.extra as UsersEntity;
      return UserDetailsScreen(user: user);
    },
  );
}
