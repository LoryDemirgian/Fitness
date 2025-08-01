import 'package:dartz/dartz.dart';
import 'package:gymify/core/core_models/entities/message_response_entity.dart';
import 'package:gymify/core/errors/failure.dart';
import 'package:gymify/modules/users/data/models/comment_model.dart';
import 'package:gymify/modules/users/domain/entities/users_entity.dart';
import 'package:gymify/modules/users/domain/parameters/get_comment_parameters.dart';
import 'package:gymify/modules/users/domain/parameters/get_users_parameters.dart';
import 'package:gymify/modules/users/domain/parameters/rate_parameters.dart';

abstract class UsersRepository {
  Future<Either<Failure, List<UsersEntity>>> getUsers(
    GetUsersParameters parameters,
  );
  Future<Either<Failure, MessageResponseEntity>> rate(
    RateParameters parameters,
  );
  Future<Either<Failure, List<CommentModel>>> getComments(
    GetCommentParameters parameters,
  );
}
