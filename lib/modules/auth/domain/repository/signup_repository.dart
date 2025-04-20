import 'package:gymify/core/errors/failure.dart';
import 'package:gymify/modules/auth/domain/parameters/register_parameters.dart';
import 'package:dartz/dartz.dart';
import 'package:gymify/modules/authentication/domain/parameters/signup_parameters.dart';
import '../entities/signup_entity.dart';
//

abstract class  SignUpRepository {
  Future<Either<Failure, SignUpEntity>>  SignUp(SignUpParameters parameters);
}
