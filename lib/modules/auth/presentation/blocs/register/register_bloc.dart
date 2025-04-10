import 'dart:async';
import 'package:gymify/core/utils/base_state.dart';
import 'package:gymify/modules/auth/domain/entities/user_entity.dart';
import 'package:gymify/modules/auth/domain/parameters/register_parameters.dart';
import 'package:gymify/modules/auth/domain/repository/auth_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'register_event.dart';

class RegisterBloc extends Bloc<RegisterEvent, BaseState<UserEntity>> {
  final AuthRepository authRepository;
  RegisterBloc(this.authRepository) : super(const BaseState<UserEntity>()) {
    on<RegisterButtonTappedEvent>(_register);
  }

  FutureOr<void> _register(RegisterButtonTappedEvent event, emit) async {
    emit(state.loading());
    final result = await authRepository.register(
      RegisterParameters(
        phoneNumber: event.phoneNumber,
        password: event.password,
        name: event.name, email: null,
      ),
    );
    result.fold((l) => emit(state.error(l)), (r) => emit(state.success(r)));
  }
}
