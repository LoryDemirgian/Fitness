

import 'package:dartz/dartz.dart';
import '../../../../core/errors/error_message_model.dart';
import '../../../../core/errors/errors_handler.dart';
import '../../../../core/errors/exception.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/services/cache_storage_services.dart';
import '../../domain/entities/resetpassword_entity.dart';
import '../../domain/parameters/resetpassword_parameters.dart';
import '../../domain/repository/resetpassword_repository.dart';
import '../data_source/auth_data_source.dart';

class ResetPasswordRepositoryImp implements ResetPasswordRepository {
  final AuthDataSource authDataSource;

  ResetPasswordRepositoryImp(this.authDataSource);

  @override
  Future<Either<Failure, ResetPasswordEntity>> resetPassword(
      ResetPasswordParameters parameters) async {
    return await ErrorsHandler.handleEither(
          () async {
        final model = await authDataSource.resetPassword(parameters);

        if (!model.status) {  // Changed from model.success to model.status
          throw ServerException(
            ErrorMessageModel(
              statusMessage: model.message,
              statusCode: 400,
            ),
          );
        }

        // Store token if available
        if (model.accessToken != null) {
          await CacheStorageServices().setToken(model.accessToken!);
        }

        return ResetPasswordEntity(
          success: model.status,  // Changed from model.success to model.status
          message: model.message,
          user: model.user?.toEntity(),
          accessToken: model.accessToken,
          tokenType: model.tokenType,
          expiresIn: model.expiresIn,
        );
      },
    );
  }
}