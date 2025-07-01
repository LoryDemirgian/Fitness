import 'package:equatable/equatable.dart';

class LoginEntity extends Equatable{
  final String message;

 const LoginEntity({required this.message});
  
  @override
  // TODO: implement props
  List<Object?> get props => [message];
}