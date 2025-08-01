import 'package:gymify/core/constants/apis_urls.dart';
import 'package:gymify/core/services/api_services.dart';
import 'package:gymify/core/utils/app_response.dart';
import 'package:gymify/modules/music/data/data_source/music_data_source.dart';
import 'package:gymify/modules/music/data/models/music_model.dart';

class MusicRemoteDataSourceImp extends MusicDataSource {
  @override
  Future<List<MusicModel>> getSongs() async {
    AppResponse response = await ApiServices().get(ApisUrls().getMusic);
    return response.toList((json) => MusicModel.fromJson(json));
  }
}
