import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
//
import '../../../../core/services/service_locator.dart';
import '../blocs/register/signup_bloc.dart';
import '../screens/signup.dart';


class SignUpRoute {
  static const String name = '/signup';

  static GoRoute route = GoRoute(
    path: name,

    builder: (context, state) => BlocProvider(
      create: (_) => sl<SignUpBloc>(), // or SignUpBloc(AuthRepository()) if not using service locator
      child: const SignUpScreen(),
    ),
  );
}
