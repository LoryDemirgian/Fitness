import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gymify/modules/authentication/domain/parameters/signup_parameters.dart';
import 'package:gymify/modules/authentication/presentation/blocs/register/signup_event.dart';
import '../../../../../core/utils/base_state.dart';
import '../../../../auth/presentation/blocs/register/register_bloc.dart';
import '../../../domain/entities/signup_entity.dart';
import '../../../domain/repository/signup_repository.dart';

//
class SignUpBloc extends Bloc<SignupEvent, BaseState<SignUpEntity>> {
  final SignUpRepository signUpRepository;
  SignUpBloc(this.signUpRepository) : super(const BaseState<SignUpEntity>()) {
    on<SignUpButtonTappedEvent>(_signup);
  }

  FutureOr<void> _signup(SignUpButtonTappedEvent event, emit) async {
    emit(state.loading());
    final result = await signUpRepository.SignUp(
      SignUpParameters(email: event.email, password: event.password,phone:event.phone,name:event.name)
    );
    result.fold((l) => emit(state.error(l)), (r) => emit(state.success(r)));
  }
}



