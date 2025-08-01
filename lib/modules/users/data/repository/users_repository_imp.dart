import 'package:dartz/dartz.dart';
import 'package:gymify/core/core_models/entities/message_response_entity.dart';
import 'package:gymify/core/errors/errors_handler.dart';
import 'package:gymify/core/errors/failure.dart';
import 'package:gymify/modules/users/data/data_source/users_data_source.dart';
import 'package:gymify/modules/users/data/models/comment_model.dart';
import 'package:gymify/modules/users/domain/entities/users_entity.dart';
import 'package:gymify/modules/users/domain/parameters/get_comment_parameters.dart';
import 'package:gymify/modules/users/domain/parameters/get_users_parameters.dart';
import 'package:gymify/modules/users/domain/parameters/rate_parameters.dart';
import 'package:gymify/modules/users/domain/repository/users_repository.dart';

class UsersRepositoryImp extends UsersRepository {
  final UsersDataSource dataSource;
  UsersRepositoryImp(this.dataSource);
  @override
  Future<Either<Failure, List<UsersEntity>>> getUsers(
    GetUsersParameters parameters,
  ) {
    return ErrorsHandler.handleEither(() => dataSource.getUsers(parameters));
  }

  @override
  Future<Either<Failure, List<CommentModel>>> getComments(
    GetCommentParameters parameters,
  ) {
    return ErrorsHandler.handleEither(() => dataSource.getComments(parameters));
  }

  @override
  Future<Either<Failure, MessageResponseEntity>> rate(
    RateParameters parameters,
  ) {
    return ErrorsHandler.handleEither(() => dataSource.rate(parameters));
  }
}
