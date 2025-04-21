

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gymify/modules/auth/presentation/blocs/resetpassword/resetpassword_event.dart';

import '../../../../../core/utils/base_state.dart';
import '../../../domain/entities/resetpassword_entity.dart';
import '../../../domain/parameters/resetpassword_parameters.dart';
import '../../../domain/repository/resetpassword_repository.dart';

class ResetPasswordBloc extends Bloc<ResetPasswordEvent, BaseState<ResetPasswordEntity>> {
  final ResetPasswordRepository repository;

  ResetPasswordBloc(this.repository) : super(const BaseState<ResetPasswordEntity>()) {
    on<ResetPasswordSubmittedEvent>(_onResetPasswordSubmitted);
  }

  Future<void> _onResetPasswordSubmitted(
      ResetPasswordSubmittedEvent event,
      Emitter<BaseState<ResetPasswordEntity>> emit,
      ) async {
    emit(state.loading());
    final result = await repository.resetPassword(
      ResetPasswordParameters(
        phone: event.phone,
        otp: event.otp,
        newPassword: event.newPassword,
        confirmPassword: event.confirmPassword,
      ),
    );
    result.fold(
          (failure) => emit(state.error(failure)),
          (success) => emit(state.success(success)),
    );
  }
}