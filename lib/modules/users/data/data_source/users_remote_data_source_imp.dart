import 'package:gymify/core/constants/apis_urls.dart';
import 'package:gymify/core/core_models/models/message_response_model.dart';
import 'package:gymify/core/services/api_services.dart';
import 'package:gymify/core/utils/app_response.dart';
import 'package:gymify/modules/users/data/data_source/users_data_source.dart';
import 'package:gymify/modules/users/data/models/comment_model.dart';
import 'package:gymify/modules/users/data/models/users_model.dart';
import 'package:gymify/modules/users/domain/parameters/get_comment_parameters.dart';
import 'package:gymify/modules/users/domain/parameters/get_users_parameters.dart';
import 'package:gymify/modules/users/domain/parameters/rate_parameters.dart';

class UsersRemoteDataSourceImp extends UsersDataSource {
  @override
  Future<List<UsersModel>> getUsers(GetUsersParameters parameters) async {
    AppResponse response = await ApiServices().post(
      ApisUrls().getUsers,
      data: parameters.toJson(),
    );
    return response.toList((json) => UsersModel.fromJson(json));
  }

  @override
  Future<MessageResponseModel> rate(RateParameters parameters) async {
    AppResponse response = await ApiServices().post(
      ApisUrls().rate(parameters.id),
      data: parameters.toJson(),
    );
    return MessageResponseModel.fromJson(response.data);
  }

  @override
  Future<List<CommentModel>> getComments(
    GetCommentParameters parameters,
  ) async {
    AppResponse response = await ApiServices().get(
      ApisUrls().getComments(parameters.id),
    );

    return response.toList((json) => CommentModel.fromJson(json));
  }
}
