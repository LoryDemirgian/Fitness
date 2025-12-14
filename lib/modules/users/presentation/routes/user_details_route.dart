import 'package:go_router/go_router.dart';
import 'package:gymify/modules/users/domain/entities/users_entity.dart';
import 'package:gymify/modules/users/presentation/screens/user_details_screen.dart';
import 'package:flutter/material.dart';

// class UserDetailsRoute {
//   static const name = "/userDetails";
//   static GoRoute route = GoRoute(
//     path: name,
//     name: name,
//     builder: (context, state) {
//       final user = state.extra as UsersEntity;
//       return UserDetailsScreen(user: user);
//     },
//   );
// }

class UserDetailsRoute {
  static const name = "/userDetails";
  static GoRoute route = GoRoute(
    path: name,
    name: name,
    builder: (context, state) {
      final user = state.extra as UsersEntity?;
      if (user == null) {
        return Scaffold(
          appBar: AppBar(title: Text('User Details')),
          body: Center(child: Text('User not found')),
        );
      }
      return UserDetailsScreen(user: user);
    },
  );
}
