import 'package:equatable/equatable.dart';

class VerifyOtpEntity extends Equatable {
  final bool status;
  final String message;
  final UserEntity user;
  final String accessToken;

  const VerifyOtpEntity({
    required this.status,
    required this.message,
    required this.user,
    required this.accessToken,
  });

  @override
  List<Object> get props => [status, message, user, accessToken];
}

class UserEntity extends Equatable {
  final String name ;
  final String email;
  final String phone;
  final int id;

  const UserEntity({
    required this.name,
    required this.email,
    required this.phone,
    required this.id,
  });

  @override
  List<Object> get props => [name, email, phone, id];
}

//