import 'package:dartz/dartz.dart';
import 'package:gymify/core/errors/error_message_model.dart';
import 'package:gymify/core/errors/errors_handler.dart';
import 'package:gymify/core/errors/exception.dart';
import 'package:gymify/core/errors/failure.dart';
import '../../domain/entities/forgotpasswordentity.dart';
import '../../domain/parameters/forgotpasswordparameters.dart';
import '../../domain/repository/forgotpasswordrepository.dart';
import '../data_source/auth_data_source.dart';


class ForgotPasswordRepositoryImp implements ForgotPasswordRepository {
  final AuthDataSource authDataSource;

  ForgotPasswordRepositoryImp(this.authDataSource);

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
}
