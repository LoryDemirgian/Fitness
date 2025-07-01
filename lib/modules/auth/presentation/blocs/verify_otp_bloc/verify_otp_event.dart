part of 'verify_otp_bloc.dart';

class VerifyOtpEvent extends Equatable {
  final String phone;
  final String otp;

  const VerifyOtpEvent({required this.phone, required this.otp});

  @override
  List<Object?> get props => [phone, otp];
}
