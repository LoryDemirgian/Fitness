import 'package:dartz/dartz.dart';
<<<<<<< HEAD

import '../../../../core/errors/error_message_model.dart';
import '../../../../core/errors/errors_handler.dart';
import '../../../../core/errors/exception.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/services/cache_storage_services.dart';
import '../../domain/entities/forgotpasswordentity.dart';
import '../../domain/entities/resetpassword_entity.dart';
import '../../domain/entities/signup_entity.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/entities/verifyotpentity.dart';
import '../../domain/parameters/forgotpasswordparameters.dart';
import '../../domain/parameters/resetpassword_parameters.dart';
import '../../domain/parameters/signup_parameters.dart';
import '../../domain/parameters/verifyotp_parameters.dart';
import '../../domain/repository/auth_repository.dart';
import '../data_source/auth_data_source.dart';
=======
import 'package:gymify/core/errors/errors_handler.dart';
import 'package:gymify/core/errors/failure.dart';
import 'package:gymify/modules/auth/data/data_source/auth_data_source.dart';
import 'package:gymify/modules/auth/domain/entities/login_entity.dart';
import 'package:gymify/modules/auth/domain/entities/register_entity.dart';
import 'package:gymify/modules/auth/domain/entities/verify_otp_entity.dart';
import 'package:gymify/modules/auth/domain/parameters/login_parameters.dart';
import 'package:gymify/modules/auth/domain/parameters/register_parameters.dart';
import 'package:gymify/modules/auth/domain/parameters/verify_otp_parameters.dart';
import 'package:gymify/modules/auth/domain/repository/auth_repository.dart';
>>>>>>> b378003 (auth-fix)

class AuthRepositoryImp extends AuthRepository {
  final AuthDataSource authDataSource;

  AuthRepositoryImp(this.authDataSource);

<<<<<<< HEAD
  Future<Either<Failure, void>> signup(SignUpParameters parameters) {
    return ErrorsHandler.handleEither(() => authDataSource.signup(parameters));
=======
  @override
  Future<Either<Failure, LoginEntity>> login(LoginParameters parameters) {
    return ErrorsHandler.handleEither(() => authDataSource.login(parameters));
  }

  @override
  Future<Either<Failure, RegisterEntity>> register(
    RegisterParameters parameters,
  ) {
    return ErrorsHandler.handleEither(
      () => authDataSource.register(parameters),
    );
  }

  @override
  Future<Either<Failure, VerifyOtpEntity>> verifyOtp(
    VerifyOtpParameters parameters,
  ) {
    return ErrorsHandler.handleEither(
      () => authDataSource.verifyOtp(parameters),
    );
>>>>>>> b378003 (auth-fix)
  }

  @override
  Future<Either<Failure, void>> forgotPassword( ForgotPasswordParameters parameters) {
    return ErrorsHandler.handleEither(() => authDataSource.forgetpassword(parameters));
  }


  @override
  Future<Either<Failure, ResetPasswordEntity>> resetPassword( ResetPasswordParameters parameters) {
    return ErrorsHandler.handleEither(() => authDataSource.resetpassword(parameters));
  }


  @override
  Future<Either<Failure, VerifyOtpEntity>> verifyotp( VerifyOtpParameters parameters) {
    return ErrorsHandler.handleEither(() => authDataSource.verifyotp(parameters));
  }
}
