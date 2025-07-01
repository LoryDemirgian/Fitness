import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gymify/core/utils/base_state.dart';
import 'package:gymify/modules/auth/domain/entities/register_entity.dart';
import 'package:gymify/modules/auth/domain/parameters/register_parameters.dart';
import 'package:gymify/modules/auth/domain/repository/auth_repository.dart';

part 'register_event.dart';

class RegisterBloc extends Bloc<RegisterEvent, BaseState<RegisterEntity>> {
  final AuthRepository authRepository;
  RegisterBloc(this.authRepository) : super(BaseState<RegisterEntity>()) {
    on<RegisterEvent>(_register);
  }

  FutureOr<void> _register(RegisterEvent event, emit) async {
    emit(state.loading());
    final result = await authRepository.register(
      RegisterParameters(
        email: event.email,
        password: event.password,
        phone: event.phone,
        name: event.name,
        confirmPassword: event.confirmPassword,
      ),
    );
    result.fold((l) => emit(state.error(l)), (r) => emit(state.success(r)));
  }
}
