
abstract class ResetPasswordEvent {}

class ResetPasswordSubmittedEvent extends ResetPasswordEvent {
  final String phone;
  final String otp;
  final String newPassword;
  final String confirmPassword;

  ResetPasswordSubmittedEvent({
    required this.phone,
    required this.otp,
    required this.newPassword,
    required this.confirmPassword,
  });
}