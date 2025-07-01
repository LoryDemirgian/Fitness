part of 'register_bloc.dart';

class RegisterEvent extends Equatable {
  final String email;
  final String password;
  final String confirmPassword;
  final String phone;
  final String name;

  const RegisterEvent({
    required this.email,
    required this.password,
    required this.phone,
    required this.name,
    required this.confirmPassword,
  });

  @override
  List<Object?> get props => [email, password, phone, name];
}
