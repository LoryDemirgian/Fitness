import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:gymify/modules/auth/presentation/screens/register_screen.dart';

class RegisterRoute {
  static const name = "/register";
  static GoRoute route = GoRoute(
    path: name,
    name: name,
    builder: (context, state) => RegisterScreen(),
  );
}
