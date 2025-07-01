import 'package:gymify/core/constants/apis_urls.dart';
import 'package:gymify/core/services/api_services.dart';
import 'package:gymify/core/utils/app_response.dart';
import 'package:gymify/core/utils/base_pagination_bloc/pagination_parameters.dart';
import 'package:gymify/modules/home/data/data_source/home_data_source.dart';
import 'package:gymify/modules/home/data/models/ads_model.dart';
import 'package:gymify/modules/home/data/models/post_model.dart';
import 'package:gymify/modules/home/domain/parameters/post_parameters.dart';

class HomeRemoteDataSourceImp extends HomeDataSource {
  @override
  Future<List<AdsModel>> getAds() async {
    final AppResponse response = await ApiServices().get(ApisUrls().getAds);
    return response.toList((json) => AdsModel.fromJson(json));
  }

  @override
  Future<List<PostModel>> getPosts(PostParameters parameters) async {
    AppResponse response = await ApiServices().get(
      ApisUrls().getPosts(parameters.page),
    );
    return response.toList((json) => PostModel.fromJson(json));
  }
}
