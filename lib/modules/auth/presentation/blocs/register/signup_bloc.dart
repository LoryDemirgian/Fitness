import 'dart:async';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/utils/base_state.dart';
import '../../../domain/entities/signup_entity.dart';
import '../../../domain/parameters/signup_parameters.dart';
import '../../../domain/repository/auth_repository.dart';

part  'signup_event.dart';

class SignUpBloc extends Bloc<SignupEvent, BaseState<void>> {
  final AuthRepository signUpRepository;
  SignUpBloc(this.signUpRepository) : super(const BaseState<void>()) {
    on<SignUpButtonTappedEvent>(_signup);
  }

  FutureOr<void> _signup(SignUpButtonTappedEvent event, emit) async {
    emit(state.loading());
    final result = await signUpRepository.signup(
      SignUpParameters(
        email: event.email,
        password: event.password,
        phone: event.phone,
        name: event.name,
      ),
    );
    result.fold(
          (failure) => emit(state.error(failure)), // Error handling
          (_) => emit(state.success("sucess")), // No data returned on success (void)
    );
  }
}
