


import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/utils/base_state.dart';
import '../../../domain/entities/forgotpasswordentity.dart';
import '../../../domain/parameters/forgotpasswordparameters.dart';
import '../../../domain/repository/auth_repository.dart';
import 'forgotpassword_event.dart';

class ForgotPasswordBloc extends Bloc<ForgotPasswordEvent, BaseState<ForgotPasswordEntity>> {
  final AuthRepository repository;

  ForgotPasswordBloc(this.repository) : super(const BaseState<ForgotPasswordEntity>()) {
    on<ForgotPasswordSubmittedEvent>(_onForgotPasswordSubmitted);
  }

  Future<void> _onForgotPasswordSubmitted(
      ForgotPasswordSubmittedEvent event,
      Emitter<BaseState<ForgotPasswordEntity>> emit,
      ) async {
    emit(state.loading());
    final result = await repository.forgotPassword(
      ForgotPasswordParameters(email: event.email),
    );
    result.fold(
          (failure) => emit(state.error(failure)),
          (success) => emit(state.success(success)),
    );
  }}