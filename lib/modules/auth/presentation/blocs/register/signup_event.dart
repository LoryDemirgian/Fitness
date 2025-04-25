//import 'package:equatable/equatable.dart';
//// event file is a part of bloc file we declare it like this , and any import will be in bloc file

part of "signup_bloc.dart";

class SignupEvent extends Equatable {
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
