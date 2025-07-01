import 'package:gymify/modules/auth/domain/entities/login_entity.dart';

class LoginModel extends LoginEntity {
  const LoginModel({required super.message});
  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(message: json["message"]);
  }
}
