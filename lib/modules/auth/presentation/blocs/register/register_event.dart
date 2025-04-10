part of 'register_bloc.dart';

sealed class RegisterEvent extends Equatable {
  const RegisterEvent();

  @override
  List<Object> get props => [];
}

class RegisterButtonTappedEvent extends RegisterEvent {
  final String phoneNumber;
  final String password;
  final String name;

  const RegisterButtonTappedEvent({
    required this.phoneNumber,
    required this.password,
    required this.name,
  });

  Map<String, dynamic> toJson() => {
        "name": name,
        "password": password,
        "phoneNumber": phoneNumber,
      };
}
