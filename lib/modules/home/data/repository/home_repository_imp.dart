import 'package:dartz/dartz.dart';
import 'package:gymify/core/errors/errors_handler.dart';
import 'package:gymify/core/errors/failure.dart';
import 'package:gymify/modules/home/data/data_source/home_data_source.dart';
import 'package:gymify/modules/home/domain/entities/ads_entity.dart';
import 'package:gymify/modules/home/domain/entities/post_entity.dart';
import 'package:gymify/modules/home/domain/parameters/post_parameters.dart';
import 'package:gymify/modules/home/domain/repository/home_repository.dart';

class HomeRepositoryImp extends HomeRepository {
  final HomeDataSource homeDataSource;
  HomeRepositoryImp(this.homeDataSource);
  @override
  Future<Either<Failure, List<AdsEntity>>> getAds() {
    return ErrorsHandler.handleEither(() => homeDataSource.getAds());
  }

  @override
  Future<Either<Failure, List<PostEntity>>> getPosts(
    PostParameters parameters,
  ) {
    return ErrorsHandler.handleEither(
      () => homeDataSource.getPosts(parameters),
    );
  }
}
