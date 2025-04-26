
import '../../../../core/utils/base_parameters.dart';

import 'package:equatable/equatable.dart';
import 'package:gymify/core/utils/base_parameters.dart';

class VerifyOtpParameters extends BaseParameters with EquatableMixin {
  final String phone;
  final String otp;

  const VerifyOtpParameters({
    required this.phone,
    required this.otp,
  });

  @override
  Map<String, dynamic> toJson() => {
    "phone": phone,
    "otp": otp,
  };

  @override
  List<Object> get props => [phone, otp];

  @override
  String toString() => 'VerifyOtpParameters(phone: $phone, otp: $otp)';
}
//