

import 'package:dartz/dartz.dart';
import 'package:gymify/modules/authentication/domain/parameters/signup_parameters.dart';
import '../../../../core/errors/errors_handler.dart';
import '../../../../core/errors/failure.dart';
import '../../../auth/domain/parameters/register_parameters.dart';
import '../../domain/entities/signup_entity.dart';
import '../../domain/repository/signup_repository.dart';
import '../data_source/Authentication_data_source.dart';


class SignUpRepositoryImp extends SignUpRepository {
  final AuthenticationDataSource authenticationDataSource;
  SignUpRepositoryImp(this.authenticationDataSource);

  @override
  Future<Either<Failure, SignUpEntity>> SignUp(SignUpParameters parameters) async {
    try {
      final model = await authenticationDataSource.SignUp(parameters);

      // Handle API-level failure
      if (!model.success) {
        return Left(Failure("Request failed"));  // Fixed: passing message as positional argument
      }

      // Handle field validation errors
      if (model.errors != null) {
        final errorMsg = _formatErrors(model.errors!);
        return Left(Failure(errorMsg));  // Fixed: passing message as positional argument
      }

      // Handle success case
      if (model.message != null) {
        return Right(SignUpEntity(
          email: parameters.email,
          password: parameters.password,
          phone: parameters.phone,
          name: parameters.name,
        ));
      }

      // Unknown successful case
      return Left(Failure("Unexpected response format"));  // Fixed
    } catch (e) {
      return Left(Failure(e.toString()));  // Fixed
    }
  }

  String _formatErrors(Map<String, dynamic> errors) {
    return errors.entries
        .map((e) => "${e.key}: ${(e.value as List).join(', ')}")
        .join('\n');
  }
}
