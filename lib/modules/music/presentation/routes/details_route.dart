import 'package:go_router/go_router.dart';
import 'package:gymify/modules/music/domain/entities/music_entity.dart';
import 'package:gymify/modules/music/presentation/screens/details_screen.dart';

class DetailsRoute {
  static const name = "/details-route";
  static GoRoute route = GoRoute(
    path: name,
    name: name,
    builder: (context, state) {
      final music = state.extra as MusicEntity;
      return DetailsScreen(song: music);
    },
  );
}
