import 'package:dartz/dartz.dart';
import 'package:gymify/modules/authentication/domain/entities/verifyotpentity.dart';
import 'package:gymify/modules/authentication/domain/parameters/verifyotp_parameters.dart';

import '../../../../core/errors/failure.dart';
import '../../data/data_source/authentication_reomte_data_source.dart';


abstract class VerifyOtpRepository {
  Future<Either<Failure, VerifyOtpEntity>> verifyOtp(VerifyOtpParameters parameters);
}
