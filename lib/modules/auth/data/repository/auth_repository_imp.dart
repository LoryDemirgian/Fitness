import 'package:dartz/dartz.dart';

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

class AuthRepositoryImp extends AuthRepository {
  final AuthDataSource authDataSource;

  AuthRepositoryImp(this.authDataSource);

  Future<Either<Failure, void>> signup(SignUpParameters parameters) {
    return ErrorsHandler.handleEither(() => authDataSource.signup(parameters));
  }

  @override
  Future<Either<Failure, void>> forgotPassword( ForgotPasswordParameters parameters) {
    return ErrorsHandler.handleEither(() => authDataSource.forgetpassword(parameters));
  }

  @override
  Future<Either<Failure, ResetPasswordEntity>> resetPassword(
      ResetPasswordParameters parameters, ) {
    return ErrorsHandler.handleEither(() async {
      final model = await authDataSource.resetpassword(parameters);

      // Convert ResetPasswordModel to ResetPasswordEntity using toEntity()
      return model; // This will return ResetPasswordEntity
    });
  }


  @override
  Future<Either<Failure, VerifyOtpEntity>> verifyotp(
      VerifyOtpParameters parameters,
      ) {
    return ErrorsHandler.handleEither(() async {
      final model = await authDataSource.verifyotp(parameters);
      return model;
    });
  }

}
