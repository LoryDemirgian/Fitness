import 'package:equatable/equatable.dart';
import 'package:gymify/modules/auth/domain/entities/verifyotpentity.dart';

class ResetPasswordEntity extends Equatable {
  final bool success;
  final String message;
  final ResetPasswordUserEntity? user;
  final String? accessToken;
  final String? tokenType;
  final int? expiresIn;

  const ResetPasswordEntity({
    required this.success,
    required this.message,
    this.user,
    this.accessToken,
    this.tokenType,
    this.expiresIn,
  });

  @override
  List<Object?> get props => [
    success,
    message,
    user,
    accessToken,
    tokenType,
    expiresIn,
  ];
}

class ResetPasswordUserEntity extends Equatable {
  final int id;
  final String name;
  final String email;
  final String phone;
  final DateTime updatedAt;
  final DateTime createdAt;

  const ResetPasswordUserEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.updatedAt,
    required this.createdAt,
  });

  @override
  List<Object> get props => [
    id,
    name,
    email,
    phone,
    updatedAt,
    createdAt,
  ];
}