

import 'package:dartz/dartz.dart';

import '../../../../core/errors/error_message_model.dart';
import '../../../../core/errors/errors_handler.dart';
import '../../../../core/errors/exception.dart';
import '../../../../core/errors/failure.dart';
import '../../domain/entities/verifyotpentity.dart';
import '../../domain/parameters/verifyotp_parameters.dart';
import '../../domain/repository/verifyotp_repository.dart';
import '../data_source/Authentication_data_source.dart';
import '../data_source/authentication_reomte_data_source.dart';

class VerifyOtpRepositoryImp implements VerifyOtpRepository {
  final AuthenticationDataSource dataSource;

  VerifyOtpRepositoryImp(this.dataSource);

  @override
  Future<Either<Failure, VerifyOtpEntity>> verifyOtp(
      VerifyOtpParameters parameters) async {
    return await ErrorsHandler.handleEither(
          ()async {
        final model = await dataSource.verifyOtp(parameters);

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
}