import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../entities/resetpassword_entity.dart';
import '../parameters/resetpassword_parameters.dart';

abstract class ResetPasswordRepository {
  Future<Either<Failure, ResetPasswordEntity>> resetPassword(ResetPasswordParameters parameters);
}