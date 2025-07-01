import 'package:dartz/dartz.dart';
import 'package:gymify/core/errors/failure.dart';
import 'package:gymify/modules/auth/domain/entities/login_entity.dart';
import 'package:gymify/modules/auth/domain/entities/register_entity.dart';
import 'package:gymify/modules/auth/domain/entities/verify_otp_entity.dart';
import 'package:gymify/modules/auth/domain/parameters/login_parameters.dart';
import 'package:gymify/modules/auth/domain/parameters/register_parameters.dart';
import 'package:gymify/modules/auth/domain/parameters/verify_otp_parameters.dart';

abstract class AuthRepository {
<<<<<<< HEAD


  Future<Either<Failure, void>>  signup(SignUpParameters parameters);

  Future<Either<Failure, void>> forgotPassword(ForgotPasswordParameters parameters);

  Future<Either<Failure, ResetPasswordEntity>> resetPassword(ResetPasswordParameters parameters);

  Future<Either<Failure, VerifyOtpEntity>> verifyotp(VerifyOtpParameters parameters);



}
=======
  Future<Either<Failure, LoginEntity>> login(LoginParameters parameters);
  Future<Either<Failure, RegisterEntity>> register(
    RegisterParameters parameters,
  );
  Future<Either<Failure, VerifyOtpEntity>> verifyOtp(
    VerifyOtpParameters parameters,
  );
}
>>>>>>> b378003 (auth-fix)
