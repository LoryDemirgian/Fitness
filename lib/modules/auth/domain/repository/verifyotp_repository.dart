import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../entities/verifyotpentity.dart';
import '../parameters/verifyotp_parameters.dart';

//
abstract class VerifyOtpRepository {
  Future<Either<Failure, VerifyOtpEntity>> verifyOtp(VerifyOtpParameters parameters);
}
