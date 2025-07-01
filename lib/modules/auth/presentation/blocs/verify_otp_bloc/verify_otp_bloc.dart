import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gymify/core/utils/base_state.dart';
import 'package:gymify/modules/auth/domain/entities/verify_otp_entity.dart';
import 'package:gymify/modules/auth/domain/parameters/verify_otp_parameters.dart';
import 'package:gymify/modules/auth/domain/repository/auth_repository.dart';


part 'verify_otp_event.dart';

class VerifyOtpBloc extends Bloc<VerifyOtpEvent, BaseState<VerifyOtpEntity>> {
  final AuthRepository authRepository;
  VerifyOtpBloc(this.authRepository) : super(BaseState<VerifyOtpEntity>()) {
    on<VerifyOtpEvent>(_verifyOtp);
  }

  FutureOr<void> _verifyOtp(VerifyOtpEvent event, emit) async {
    emit(state.loading());
    final result = await authRepository.verifyOtp(
      VerifyOtpParameters(otp: event.otp, phone: event.phone),
    );
    result.fold((l) => emit(state.error(l)), (r) => emit(state.success(r)));
  }
}
