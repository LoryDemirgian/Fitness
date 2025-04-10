import 'package:gymify/modules/auth/presentation/screens/login_screen.dart';
import 'package:go_router/go_router.dart';

import '../../../auth/presentation/screens/register_screen.dart';
import '../screens/signup.dart';
import '../screens/verifyotp_screen.dart';


class VerifyOtpScreenRoute{
  static const String name = '/test1';

  static GoRoute route = GoRoute(
    path: name,
    // redirect: (context, state) {
    //   storage handler has token
    //   return
    // },

    builder: (context, state) => VerifyOtpScreen(),
  );
}
