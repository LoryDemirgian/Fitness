import 'package:gymify/modules/home/domain/entities/item_entity.dart';
import 'package:gymify/modules/home/domain/parameters/items_pagination_parameters.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../entities/category_entity.dart';
import '../parameters/get_category_parameters.dart';

abstract class HomeRepository {
  Future<Either<Failure, List<CategoryEntity>>> getCategories(
      GetCategoryParameters parameters);

  Future<Either<Failure, List<ItemEntity>>> fetchPaginationData(
      ItemsPaginationParameters parameters);
}
