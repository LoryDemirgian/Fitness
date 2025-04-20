import 'package:dartz/dartz.dart';
import 'package:gymify/core/errors/failure.dart';

import '../entities/forgotpasswordentity.dart';
import '../parameters/forgotpasswordparameters.dart';


abstract class ForgotPasswordRepository {
  Future<Either<Failure, ForgotPasswordEntity>> forgotPassword(ForgotPasswordParameters parameters);
}