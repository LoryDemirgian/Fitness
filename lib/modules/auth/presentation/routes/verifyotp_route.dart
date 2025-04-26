import 'package:go_router/go_router.dart';
import '../screens/verifyotp_screen.dart';
//

class VerifyOtpScreenRoute{
  static const String name = '/verifyotp';

  static GoRoute route = GoRoute(
    path: name,

    builder: (context, state) => VerifyOtpScreen(),
  );
}
