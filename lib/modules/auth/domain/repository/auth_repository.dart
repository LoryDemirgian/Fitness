import 'package:gymify/core/errors/failure.dart';
import 'package:gymify/modules/auth/domain/entities/user_entity.dart';
import 'package:gymify/modules/auth/domain/parameters/login_parameters.dart';
import 'package:gymify/modules/auth/domain/parameters/register_parameters.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepository {
  Future<Either<Failure, UserEntity>> login(LoginParameters parameters);
  Future<Either<Failure, UserEntity>> register(RegisterParameters parameters);
}
