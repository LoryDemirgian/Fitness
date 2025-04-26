import 'package:equatable/equatable.dart';
import 'package:gymify/modules/auth/domain/entities/user_entity.dart';



class ResetPasswordEntity extends Equatable {
  final bool success;
  final String message;
  final UserEntity? user;
  final String? accessToken;


  const ResetPasswordEntity({
    required this.success,
    required this.message,
    this.user,
    this.accessToken,

  });

  @override
  List<Object?> get props => [
    success,
    message,
    user,
    accessToken,

  ];
}