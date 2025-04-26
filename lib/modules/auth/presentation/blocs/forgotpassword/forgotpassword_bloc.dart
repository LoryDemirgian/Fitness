import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/utils/base_state.dart';
import '../../../domain/entities/forgotpasswordentity.dart';
import '../../../domain/parameters/forgotpasswordparameters.dart';
import '../../../domain/repository/auth_repository.dart';
import 'forgotpassword_event.dart';


class ForgotPasswordBloc extends Bloc<ForgotPasswordEvent, BaseState<void>> {
  final AuthRepository repository;

  ForgotPasswordBloc(this.repository) : super(const BaseState<void>()) {
    on<ForgotPasswordSubmittedEvent>(_onForgotPasswordSubmitted);
  }

  Future<void> _onForgotPasswordSubmitted(
      ForgotPasswordSubmittedEvent event,
      Emitter<BaseState<void>> emit,
      ) async {
    emit(state.loading());

    // Call the repository method (which now returns void)
    final result = await repository.forgotPassword(
      ForgotPasswordParameters(email: event.email),
    );

    // Handle success or failure based on the result
    result.fold(
          (failure) => emit(state.error(failure)), // Error handling
          (_) => emit(state.success("password sent")), // No data returned on success (void)
    );
  }
}
