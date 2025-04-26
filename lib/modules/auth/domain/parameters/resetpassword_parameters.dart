import 'package:equatable/equatable.dart';
import 'package:gymify/core/utils/base_parameters.dart';

class ResetPasswordParameters extends BaseParameters with EquatableMixin {
  final String phone;
  final String otp;
  final String newPassword;
  final String confirmPassword;

  const ResetPasswordParameters({
    required this.phone,
    required this.otp,
    required this.newPassword,
    required this.confirmPassword,
  });

  @override
  Map<String, dynamic> toJson() => {
    'phone': phone,
    'otp': otp,
    'new_password': newPassword,
    'confirm_password': confirmPassword,
  };

  @override
  List<Object> get props => [phone, otp, newPassword, confirmPassword];
}