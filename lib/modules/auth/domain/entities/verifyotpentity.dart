import 'package:equatable/equatable.dart';
import '../../domain/entities/user_entity.dart'; // Import your global UserEntity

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
