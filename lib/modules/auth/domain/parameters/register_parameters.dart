import 'package:gymify/core/utils/base_parameters.dart';

class RegisterParameters extends BaseParameters {
  final String email;
  final String password;
  final String phone;
  final String name;
  final String confirmPassword;
  const RegisterParameters({
    required this.email,
    required this.password,
    required this.phone,
    required this.name,
    required this.confirmPassword,
  });

  @override
  Map<String, dynamic> toJson() => {
    "email": email,
    "password": password,
    "name": name,
    "phone": phone,
    "password_confirmation": confirmPassword,
  };

  @override
  List<Object> get props => [email, password, phone, name];
}
