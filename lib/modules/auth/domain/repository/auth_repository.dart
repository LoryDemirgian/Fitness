

import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../entities/forgotpasswordentity.dart';
import '../entities/resetpassword_entity.dart';
import '../entities/signup_entity.dart';
import '../entities/verifyotpentity.dart';
import '../parameters/forgotpasswordparameters.dart';
import '../parameters/resetpassword_parameters.dart';
import '../parameters/signup_parameters.dart';
import '../parameters/verifyotp_parameters.dart';

abstract class AuthRepository {


  Future<Either<Failure, SignUpEntity>>  SignUp(SignUpParameters parameters);

  Future<Either<Failure, ForgotPasswordEntity>> forgotPassword(ForgotPasswordParameters parameters);

  Future<Either<Failure, ResetPasswordEntity>> resetPassword(ResetPasswordParameters parameters);

  Future<Either<Failure, VerifyOtpEntity>> verifyOtp(VerifyOtpParameters parameters);



}