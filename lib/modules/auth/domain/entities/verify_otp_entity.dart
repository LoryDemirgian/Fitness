import 'package:equatable/equatable.dart';

class VerifyOtpEntity extends Equatable {
  final String name;
  final String email;
  final String phone;
  final int id;

  const VerifyOtpEntity({
    required this.name,
    required this.email,
    required this.phone,
    required this.id,
  });

  @override
  List<Object> get props => [name, email, phone, id];
}
