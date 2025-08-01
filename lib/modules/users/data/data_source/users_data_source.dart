import 'package:gymify/core/core_models/models/message_response_model.dart';
import 'package:gymify/modules/users/data/models/comment_model.dart';
import 'package:gymify/modules/users/data/models/users_model.dart';
import 'package:gymify/modules/users/domain/parameters/get_comment_parameters.dart';
import 'package:gymify/modules/users/domain/parameters/get_users_parameters.dart';
import 'package:gymify/modules/users/domain/parameters/rate_parameters.dart';

abstract class UsersDataSource {
  Future<List<UsersModel>> getUsers(GetUsersParameters parameters);
  Future<MessageResponseModel> rate(RateParameters parameters);
  Future<List<CommentModel>> getComments(GetCommentParameters parameters);
}
