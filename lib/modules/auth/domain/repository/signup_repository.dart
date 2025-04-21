import 'package:gymify/core/errors/failure.dart';
import 'package:dartz/dartz.dart';
import '../entities/signup_entity.dart';
import '../parameters/signup_parameters.dart';
//

abstract class  SignUpRepository {
  Future<Either<Failure, SignUpEntity>>  SignUp(SignUpParameters parameters);
}
