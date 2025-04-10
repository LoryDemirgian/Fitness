import 'package:gymify/modules/home/data/models/item_model.dart';
import 'package:gymify/modules/home/domain/parameters/items_pagination_parameters.dart';

import '../../../../core/constants/apis_urls.dart';
import '../../../../core/services/api_services.dart';
import '../../../../core/utils/app_response.dart';
import '../../domain/parameters/get_category_parameters.dart';
import '../models/category_model.dart';
import 'home_data_source.dart';

class HomeDataSourceImp extends HomeDataSource {
  @override
  Future<List<CategoryModel>> getCategories(
      GetCategoryParameters parameters) async {
    AppResponse response =
        await ApiServices().get(ApisUrls().getCategories(parameters.id));

    return response
        .toList<CategoryModel>((json) => CategoryModel.fromJson(json));
  }

  @override
  Future<List<ItemModel>> fetchPaginationData(
      ItemsPaginationParameters parameters) async {
    // throw SessionExpiredException(); // TODO: you can test SessionExpired by un comment this line
    await Future.delayed(const Duration(seconds: 3));

    List<ItemModel> data = List.generate(
        30, (index) => ItemModel(id: "$index", name: "item $index"));
    if (parameters.skipCount < data.length) {
      data = data.skip(parameters.skipCount).toList();
    } else {
      data = [];
    }

    if (data.length > parameters.maxResultCount) {
      data = data.take(parameters.maxResultCount).toList();
    }
    return data;
  }
}
