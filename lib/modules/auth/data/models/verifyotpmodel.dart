import '../../domain/entities/verifyotpentity.dart';
import 'user_model.dart';
class VerifyOtpModel extends VerifyOtpEntity {
   VerifyOtpModel({
    required bool status,
    required String message,
    UserModel? user,
    String? accessToken,
    String? tokenType,
    int? expiresIn,
  }) : super(
    status: status,
    message: message,
    user: user ?? UserModel(id: 0, name: '', email: '', phone: ''),
    accessToken: accessToken ?? '',
  );

  factory VerifyOtpModel.fromJson(Map<String, dynamic> json) {
    final userJson = json['user'];
    final UserModel? user = userJson != null ? UserModel.fromJson(userJson) : null;
    return VerifyOtpModel(
      status: json['status'] ?? false,
      message: json['message'] ?? 'Unknown response',
      user: user,
      accessToken: json['access_token'],
      tokenType: json['token_type'],
      expiresIn: json['expires_in'],
    );
  }
}
