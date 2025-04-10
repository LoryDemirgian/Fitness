import 'package:gymify/modules/authentication/domain/parameters/signup_parameters.dart';
import '../../domain/parameters/verifyotp_parameters.dart';
import '../models/signup_model.dart';
import '../models/verification/verifyotpmodel.dart';

abstract class AuthenticationDataSource {
  Future<SignUpModel> SignUp(SignUpParameters parameters);

  Future<VerifyOtpModel> verifyOtp(VerifyOtpParameters parameters);
  }

