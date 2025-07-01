import 'package:gymify/modules/auth/domain/entities/register_entity.dart';

class RegisterModel extends RegisterEntity {
  const RegisterModel({required super.message});
  factory RegisterModel.fromJson(Map<String, dynamic> json) {
    return RegisterModel(message: json["message"]);
  }
}
