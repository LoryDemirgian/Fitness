import 'package:dartz/dartz.dart';
import 'package:gymify/core/errors/failure.dart';
import 'package:gymify/modules/home/domain/entities/ads_entity.dart';
import 'package:gymify/modules/home/domain/entities/post_entity.dart';
import 'package:gymify/modules/home/domain/parameters/post_parameters.dart';

abstract class HomeRepository {
  Future<Either<Failure, List<AdsEntity>>> getAds();
  Future<Either<Failure, List<PostEntity>>> getPosts(PostParameters parameters);
}
