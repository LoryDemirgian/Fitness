import 'package:go_router/go_router.dart';
import 'package:gymify/modules/music/presentation/screens/music_screen.dart';

class MusicRoute {
  static const name = "/music-route";
  static GoRoute route = GoRoute(
    path: name,
    name: name,
    builder: (context, state) => MusicScreen(),
  );
}
