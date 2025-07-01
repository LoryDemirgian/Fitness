import 'package:equatable/equatable.dart';
<<<<<<< HEAD
import 'package:gymify/modules/auth/domain/entities/user_entity.dart';


=======
import 'package:gymify/modules/auth/domain/entities/verify_otp_entity.dart';
>>>>>>> b378003 (auth-fix)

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