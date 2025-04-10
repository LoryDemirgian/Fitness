import 'package:gymify/modules/home/domain/entities/item_entity.dart';
import 'package:gymify/modules/home/domain/parameters/items_pagination_parameters.dart';
import 'package:dartz/dartz.dart';
import 'package:gymify/modules/home/domain/parameters/items_pagination_parameters.dart';

import '../../../../core/errors/errors_handler.dart';
import '../../../../core/errors/failure.dart';
import '../../domain/entities/category_entity.dart';
import '../../domain/parameters/get_category_parameters.dart';
import '../../domain/repository/home_repository.dart';
import '../data_source/home_data_source.dart';

class HomeRepositoryImp extends HomeRepository {
  final HomeDataSource homeDataSource;
  HomeRepositoryImp(this.homeDataSource);

  @override
  Future<Either<Failure, List<CategoryEntity>>> getCategories(
      GetCategoryParameters parameters) async {
    return ErrorsHandler.handleEither(() => homeDataSource.getCategories(parameters));
  }

  @override
  Future<Either<Failure, List<ItemEntity>>> fetchPaginationData(ItemsPaginationParameters parameters) {
    return ErrorsHandler.handleEither(() => homeDataSource.fetchPaginationData(parameters));
  }
}
