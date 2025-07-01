import 'package:go_router/go_router.dart';
import 'package:gymify/modules/auth/presentation/screens/verify_code_screen.dart';

class VerifyCodeRoute {
  static const name = "/verify";
  static GoRoute route = GoRoute(
    path: name,
    name: name,
    builder: (context, state) {
      final phone = state.extra as String;

      return VerifyCodeScreen(phone: phone);
    },
  );
}
