import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
<<<<<<< HEAD
//
import '../../../../core/services/service_locator.dart';
import '../blocs/register/signup_bloc.dart';
import '../screens/signup.dart';


class SignUpRoute {
  static const String name = '/signup';
=======
import 'package:gymify/modules/auth/presentation/screens/register_screen.dart';
>>>>>>> b378003 (auth-fix)

class RegisterRoute {
  static const name = "/register";
  static GoRoute route = GoRoute(
    path: name,
<<<<<<< HEAD

    builder: (context, state) => BlocProvider(
      create: (_) => sl<SignUpBloc>(), // or SignUpBloc(AuthRepository()) if not using service locator
      child: const SignUpScreen(),
    ),
=======
    name: name,
    builder: (context, state) => RegisterScreen(),
>>>>>>> b378003 (auth-fix)
  );
}
