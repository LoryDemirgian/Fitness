import 'package:gymify/modules/home/data/models/ads_model.dart';
import 'package:gymify/modules/home/data/models/post_model.dart';
import 'package:gymify/modules/home/domain/parameters/post_parameters.dart';

abstract class HomeDataSource {
  Future<List<AdsModel>> getAds();
  Future<List<PostModel>> getPosts(PostParameters parameters);
}
