import 'package:gymify/core/utils/base_parameters.dart';

class LoginParameters extends BaseParameters {
  final String email;
  final String password;

  const LoginParameters({required this.email, required this.password});
  @override
  List<Object?> get props => [email,password];

  @override
  Map<String, dynamic> toJson() {
   return {
    "email":email,
    "password":password,
   };
  }
}
