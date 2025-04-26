import 'package:go_router/go_router.dart';
import '../screens/introscreen.dart';

//

class IntroRoute{
  static const String name = '/intro';

  static GoRoute route = GoRoute(
    path: name,

    builder: (context, state) => IntroScreen(),
  );
}
