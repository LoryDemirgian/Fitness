import 'package:gymify/modules/auth/presentation/screens/login_screen.dart';
import 'package:go_router/go_router.dart';

import '../../../auth/presentation/screens/register_screen.dart';
import '../screens/signup.dart';
import '../screens/verifyotp_screen.dart';
//

class VerifyOtpScreenRoute{
  static const String name = '/verifyotp';

  static GoRoute route = GoRoute(
    path: name,

    builder: (context, state) => VerifyOtpScreen(),
  );
}
