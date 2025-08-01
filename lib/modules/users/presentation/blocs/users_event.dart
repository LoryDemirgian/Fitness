part of 'users_bloc.dart';

sealed class UsersEvent extends Equatable {}

class GetUsersEvent extends UsersEvent {
  final String role;
  GetUsersEvent(this.role);
  @override
  List<Object?> get props => [role];
}
