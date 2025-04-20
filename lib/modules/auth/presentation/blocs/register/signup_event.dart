
import 'package:equatable/equatable.dart';
//
sealed class SignupEvent extends Equatable {
  const SignupEvent();

  @override
  List<Object> get props => [];
}

class SignUpButtonTappedEvent extends SignupEvent {
  final String email;
  final String password;
  final String phone;
  final String name;

  const SignUpButtonTappedEvent({
    required this.email,
    required this.password,
    required this.name,
    required this.phone,
  });
}
