import '../../domain/entities/resetpassword_entity.dart';

class ResetPasswordModel {
  final bool status;
  final String message;
  final ResetPasswordUserModel? user;
  final String? accessToken;
  final String? tokenType;
  final int? expiresIn;

  const ResetPasswordModel({
    required this.status,
    required this.message,
    this.user,
    this.accessToken,
    this.tokenType,
    this.expiresIn,
  });

  factory ResetPasswordModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] ?? {};
    final userJson = data['user'];
    final ResetPasswordUserModel? user = userJson != null
        ? ResetPasswordUserModel.fromJson(userJson)
        : null;

    return ResetPasswordModel(
      status: data['status'] ?? false,
      message: data['message'] ?? json['message'] ?? 'Unknown response',
      user: user,
      accessToken: data['access_token'],
      tokenType: data['token_type'],
      expiresIn: data['expires_in'],
    );
  }

  ResetPasswordEntity toEntity() {
    return ResetPasswordEntity(
      success: status,
      message: message,
      user: user?.toEntity(),
      accessToken: accessToken,
      tokenType: tokenType,
      expiresIn: expiresIn,
    );
  }
}

class ResetPasswordUserModel {
  final int id;
  final String name;
  final String email;
  final String phone;
  final DateTime updatedAt;
  final DateTime createdAt;

  ResetPasswordUserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.updatedAt,
    required this.createdAt,
  });

  factory ResetPasswordUserModel.fromJson(Map<String, dynamic> json) {
    return ResetPasswordUserModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      updatedAt: DateTime.parse(json['updated_at'] ?? DateTime.now().toString()),
      createdAt: DateTime.parse(json['created_at'] ?? DateTime.now().toString()),
    );
  }

  ResetPasswordUserEntity toEntity() {
    return ResetPasswordUserEntity(
      id: id,
      name: name,
      email: email,
      phone: phone,
      updatedAt: updatedAt,
      createdAt: createdAt,
    );
  }
}