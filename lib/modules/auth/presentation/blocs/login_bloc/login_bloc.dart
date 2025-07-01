import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gymify/core/utils/base_state.dart';
import 'package:gymify/modules/auth/domain/entities/login_entity.dart';
import 'package:gymify/modules/auth/domain/parameters/login_parameters.dart';
import 'package:gymify/modules/auth/domain/repository/auth_repository.dart';

part 'login_event.dart';

class LoginBloc extends Bloc<LoginEvent, BaseState<LoginEntity>> {
  final AuthRepository authRepository;
  LoginBloc(this.authRepository) : super(BaseState<LoginEntity>()) {
    on<LoginEvent>(_login);
  }
  FutureOr<void> _login(LoginEvent event, emit) async {
    emit(state.loading());
    final result = await authRepository.login(
      LoginParameters(email: event.email, password: event.password),
    );
    result.fold((l) => emit(state.error(l)), (r) => emit(state.success(r)));
  }
}
