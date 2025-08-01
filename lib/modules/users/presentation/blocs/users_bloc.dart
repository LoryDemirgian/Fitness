import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gymify/core/utils/base_state.dart';
import 'package:gymify/modules/users/domain/entities/users_entity.dart';
import 'package:gymify/modules/users/domain/parameters/get_users_parameters.dart';
import 'package:gymify/modules/users/domain/repository/users_repository.dart';

part 'users_event.dart';

class UsersBloc extends Bloc<UsersEvent, BaseState<List<UsersEntity>>> {
  final UsersRepository repository;
  UsersBloc(this.repository) : super(BaseState<List<UsersEntity>>()) {
    on<GetUsersEvent>(_getUsersEvent);
  }

  Future<void> _getUsersEvent(GetUsersEvent event, emit) async {
    emit(state.loading());
    final result = await repository.getUsers(
      GetUsersParameters(role: event.role),
    );

    result.fold((l) => emit(state.error(l)), (r) => emit(state.success(r)));
  }
}
