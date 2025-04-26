import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gymify/modules/auth/presentation/blocs/verifyregister/verifyotpevent.dart';
import '../../../../../core/errors/failure.dart';
import '../../../../../core/services/cache_storage_services.dart';
import '../../../../../core/utils/base_state.dart';
import '../../../domain/entities/verifyotpentity.dart';
import '../../../domain/parameters/verifyotp_parameters.dart';
import '../../../domain/repository/auth_repository.dart';
import 'package:go_router/go_router.dart';


/*class VerifyOtpBloc extends Bloc<VerifyOtpEvent, BaseState<VerifyOtpEntity>> {
  final AuthRepository repository;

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
}*/



import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';


/*
class VerifyOtpBloc extends Bloc<VerifyOtpEvent, BaseState<VerifyOtpEntity>> {
  final AuthRepository repository;

  VerifyOtpBloc(this.repository) : super(const BaseState<VerifyOtpEntity>()) {
    on<VerifyOtpSubmittedEvent>(_onVerifyOtpSubmitted);
  }

  Future<void> _onVerifyOtpSubmitted(
      VerifyOtpSubmittedEvent event,
      Emitter<BaseState<VerifyOtpEntity>> emit,
      ) async {
    try {
      // Emit the loading state initially
      emit(state.loading());

      // Await the result of the API call
      final result = await repository.verifyotp(
        VerifyOtpParameters(
          phone: event.phone,
          otp: event.otp,
        ),
      );

      // Handle the result using fold, which ensures the result is properly handled
      await result.fold(
            (failure) async {
          // If failure, emit the error state
          emit(state.error(failure));
        },
            (success) async {
          // If success, store the token if necessary and emit success state
          if (success.accessToken.isNotEmpty) {
            await CacheStorageServices().setToken(success.accessToken);
          }

          // Finally, emit the success state with the data
          emit(state.success(success));
        },
      );
    } catch (e) {
      // If an exception occurs, handle it by emitting an error state
      emit(state.error(Failure(e.toString())));
    }
  }
}
*/

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/utils/base_state.dart';
import '../../../domain/entities/verifyotpentity.dart';
import '../../../domain/parameters/verifyotp_parameters.dart';
import '../../../domain/repository/auth_repository.dart';
import 'verifyotpevent.dart';
import '../../../../../core/services/cache_storage_services.dart';

class VerifyOtpBloc extends Bloc<VerifyOtpEvent, BaseState<VerifyOtpEntity>> {
  final AuthRepository repository;

  VerifyOtpBloc(this.repository) : super(const BaseState<VerifyOtpEntity>()) {
    on<VerifyOtpSubmittedEvent>(_onVerifyOtpSubmitted);
  }

  Future<void> _onVerifyOtpSubmitted(
      VerifyOtpSubmittedEvent event,
      Emitter<BaseState<VerifyOtpEntity>> emit,
      ) async {
    emit(state.loading());

    // Call the repository method to verify OTP and await its result
    final result = await repository.verifyotp(
      VerifyOtpParameters(
        phone: event.phone,
        otp: event.otp,
      ),
    );

    // Handle success or failure based on the result
    result.fold(
          (failure) => emit(state.error(failure)), // Handle failure
          (success) => emit(state.success(success)), // Handle success
    );
  }
}



