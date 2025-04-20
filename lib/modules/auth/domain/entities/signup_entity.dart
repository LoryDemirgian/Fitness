import 'package:equatable/equatable.dart';

class SignUpEntity extends Equatable {

  final String? email;
  final String? password;
  final String? phone;
  final String ?name;


  const SignUpEntity({
    required this.password,
    required this.email,
    required this.phone,
    required this.name

  });

  @override
  List<Object?> get props {
    return [
      password,
      email,
      phone,
      name,
    ];
  }
}
//