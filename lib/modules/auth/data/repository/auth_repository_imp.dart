import 'package:dartz/dartz.dart';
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

class AuthRepositoryImp extends AuthRepository {
  final AuthDataSource authDataSource;

  AuthRepositoryImp(this.authDataSource);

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
  }

}
