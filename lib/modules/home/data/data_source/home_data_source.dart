import 'package:gymify/modules/home/data/models/item_model.dart';
import 'package:gymify/modules/home/domain/parameters/items_pagination_parameters.dart';

import '../../domain/parameters/get_category_parameters.dart';
import '../models/category_model.dart';

abstract class HomeDataSource {
  Future<List<CategoryModel>> getCategories(GetCategoryParameters parameters);

  Future<List<ItemModel>> fetchPaginationData(ItemsPaginationParameters parameters);
}
