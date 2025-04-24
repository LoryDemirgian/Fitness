

import 'package:dartz/dartz.dart';

import '../../../../core/errors/error_message_model.dart';
import '../../../../core/errors/errors_handler.dart';
import '../../../../core/errors/exception.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/services/cache_storage_services.dart';
import '../../domain/entities/forgotpasswordentity.dart';
import '../../domain/entities/resetpassword_entity.dart';
import '../../domain/entities/signup_entity.dart';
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

  @override
  Future<Either<Failure, ForgotPasswordEntity>> forgotPassword(
      ForgotPasswordParameters parameters) async {
    return await ErrorsHandler.handleEither(
          () async {
        final model = await authDataSource.ForgotPassword(parameters);

        if (!model.success) {
          throw ServerException(
            ErrorMessageModel(
              statusMessage: model.message,
              statusCode: 400,
            ),
          );
        }

        return ForgotPasswordEntity(
          success: model.success,
          message: model.message,
        );
      },
    );
  }


  @override
  Future<Either<Failure, ResetPasswordEntity>> resetPassword(
      ResetPasswordParameters parameters) async {
    return await ErrorsHandler.handleEither(
          () async {
        final model = await authDataSource.resetPassword(parameters);

        if (!model.status) { // Changed from model.success to model.status
          throw ServerException(
            ErrorMessageModel(
              statusMessage: model.message,
              statusCode: 400,
            ),
          );
        }

        return ResetPasswordEntity(
          success: model.status,
          // Changed from model.success to model.status
          message: model.message,
          user: model.user?.toEntity(),
          accessToken: model.accessToken,
          tokenType: model.tokenType,
          expiresIn: model.expiresIn,
        );
      },
    );
  }



  /*Future<Either<Failure, VerifyOtpEntity>> verifyOtp(
      VerifyOtpParameters parameters) async {
    return await ErrorsHandler.handleEither(
          () async {
        final model = await authDataSource.verifyOtp(parameters);

        if (!model.status) {
          throw ServerException(
            ErrorMessageModel(
              statusMessage: model.message, // Use the message from the API
              statusCode: 400, // Replace with actual status code if available
            ),
          );
        }

        return VerifyOtpEntity(
          status: model.status,
          message: model.message,
          user: UserEntity(
            name: model.user?.name ?? '',
            email: model.user?.email ?? '',
            phone: model.user?.phone ?? '',
            id: model.user?.id ?? 0,
          ),
          accessToken: model.accessToken ?? '',
        );
      },
    );
  }
*/
  @override
  Future<Either<Failure, VerifyOtpEntity>> verifyOtp(
      VerifyOtpParameters parameters) async {
    return await ErrorsHandler.handleEither(
          () async {
        final model = await authDataSource.verifyOtp(parameters);

        // Only throw if status is explicitly false
        if (model.status == false) {
          throw ServerException(
            ErrorMessageModel(
              statusMessage: model.message,
              statusCode: 400,
            ),
          );
        }

        return VerifyOtpEntity(
          status: model.status,
          message: model.message,
          user: UserEntity(
            name: model.user?.name ?? '',
            email: model.user?.email ?? '',
            phone: model.user?.phone ?? '',
            id: model.user?.id ?? 0,
          ),
          accessToken: model.accessToken ?? '',
        );
      },
    );
  }
  Future<Either<Failure, SignUpEntity>> SignUp(SignUpParameters parameters) {
    return ErrorsHandler.handleEither(() async {
      final model = await authDataSource.SignUp(parameters);

      if (!model.success) {
        throw Failure("Request failed");
      }

      if (model.errors != null) {
        final errorMsg = _formatErrors(model.errors!);
        throw Failure(errorMsg);
      }

      if (model.message != null) {
        return SignUpEntity(
          email: parameters.email,
          password: parameters.password,
          phone: parameters.phone,
          name: parameters.name,
        );
      }

      throw Failure("Unexpected response format");
    });
  }


  String _formatErrors(Map<String, dynamic> errors) {
    return errors.entries
        .map((e) => "${e.key}: ${(e.value as List).join(', ')}")
        .join('\n');
  }
}


