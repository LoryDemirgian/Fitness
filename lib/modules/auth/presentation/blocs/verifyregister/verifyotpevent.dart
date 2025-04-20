// verify_otp_event.dart

import 'package:equatable/equatable.dart';

sealed class VerifyOtpEvent extends Equatable {
  const VerifyOtpEvent();

  @override
  List<Object> get props => [];
}

class VerifyOtpSubmittedEvent extends VerifyOtpEvent {
  final String phone;
  final String otp;

  const VerifyOtpSubmittedEvent({
    required this.phone,
    required this.otp,
  });

  @override
  List<Object> get props => [phone, otp];
}
//