import 'package:go_router/go_router.dart';
import '../screens/firstscreen.dart';



class FirstRoute{
  static const String name = '/first';

  static GoRoute route = GoRoute(
    path: name,
    // redirect: (context, state) {
    //   storage handler has token
    //   return
    // },
    builder: (context, state) => FirstScreen(),
  );
}
