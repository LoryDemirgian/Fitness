import 'package:go_router/go_router.dart';
import 'package:gymify/modules/events/presentation/screens/events_screen.dart';

class EventsRoute {
  static const name = "/events";
  static GoRoute route = GoRoute(
    path: name,
    name: name,
    builder: (context, state) => EventsScreen(),
  );
}
