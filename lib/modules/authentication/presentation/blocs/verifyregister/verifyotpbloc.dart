import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gymify/modules/authentication/domain/entities/verifyotpentity.dart';
import 'package:gymify/modules/authentication/presentation/blocs/verifyregister/verifyotpevent.dart';

import '../../../../../core/utils/base_state.dart';
import '../../../data/data_source/authentication_reomte_data_source.dart';
import '../../../domain/parameters/verifyotp_parameters.dart';
import '../../../domain/repository/verifyotp_repository.dart';


class VerifyOtpBloc extends Bloc<VerifyOtpEvent, BaseState<VerifyOtpEntity>> {
  final VerifyOtpRepository repository;

  VerifyOtpBloc(this.repository) : super(const BaseState<VerifyOtpEntity>()) {
    on<VerifyOtpSubmittedEvent>(_onVerifyOtpSubmitted);
  }

  Future<void> _onVerifyOtpSubmitted(
      VerifyOtpSubmittedEvent event,
      Emitter<BaseState<VerifyOtpEntity>> emit,
      ) async {
    emit(state.loading());
    final result = await repository.verifyOtp(
      VerifyOtpParameters(
        phone: event.phone,
        otp: event.otp,
      ),
    );
    result.fold(
          (failure) => emit(state.error(failure)),
          (success) => emit(state.success(success)),
    );
  }
}
