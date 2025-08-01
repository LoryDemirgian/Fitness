import 'package:gymify/modules/music/data/models/music_model.dart';

abstract class MusicDataSource {
  Future<List<MusicModel>> getSongs();
}
