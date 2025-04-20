import '../../domain/parameters/forgotpasswordparameters.dart';
import '../../domain/parameters/signup_parameters.dart';
import '../../domain/parameters/verifyotp_parameters.dart';
import '../models/forgotpassword_model.dart';
import '../models/signup_model.dart';
import '../models/verifyotpmodel.dart';

abstract class AuthDataSource {
  Future<SignUpModel> SignUp(SignUpParameters parameters);

  Future<VerifyOtpModel> verifyOtp(VerifyOtpParameters parameters);

  Future<ForgotPasswordModel> ForgotPassword(ForgotPasswordParameters parameters);
  }
//
