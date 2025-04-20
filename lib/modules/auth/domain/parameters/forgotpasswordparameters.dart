import 'package:equatable/equatable.dart';
import 'package:gymify/core/utils/base_parameters.dart';

class ForgotPasswordParameters extends BaseParameters with EquatableMixin {
  final String email;

  const ForgotPasswordParameters({required this.email});

  @override
  Map<String, dynamic> toJson() => {
    "email": email,
  };

  @override
  List<Object> get props => [email];
}