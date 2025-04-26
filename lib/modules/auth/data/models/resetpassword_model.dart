import 'package:gymify/modules/auth/data/models/user_model.dart';

import '../../domain/entities/resetpassword_entity.dart';
import '../../domain/entities/user_entity.dart';


class ResetPasswordModel extends ResetPasswordEntity {
  const ResetPasswordModel({
    required bool success,
    required String message,
    UserEntity? user,
    String? accessToken,

  }) : super(
    success: success,
    message: message,
    user: user,
    accessToken: accessToken,

  );

  factory ResetPasswordModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] ?? {};
    final userJson = data['user'];

    return ResetPasswordModel(
      success: data['status'] ?? false,
      message: data['message'] ?? json['message'] ?? 'Unknown response',
      user: userJson != null ? UserModel.fromJson(userJson) : null,
      accessToken: data['access_token'],

    );
  }
}



