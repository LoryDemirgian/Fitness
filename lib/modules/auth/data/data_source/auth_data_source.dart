<<<<<<< HEAD
import '../../domain/parameters/forgotpasswordparameters.dart';
import '../../domain/parameters/resetpassword_parameters.dart';
import '../../domain/parameters/signup_parameters.dart';
import '../../domain/parameters/verifyotp_parameters.dart';
import '../models/resetpassword_model.dart';
import '../models/verifyotpmodel.dart';

abstract class AuthDataSource {
 // Future<void> SignUpModel(SignUpParameters parameters);
 /// function name  in camel case  first char is lower
 ///edit another function 
   Future<void> signup(SignUpParameters parameters);

  Future<VerifyOtpModel> verifyotp(VerifyOtpParameters parameters);

   Future<void> forgetpassword(ForgotPasswordParameters parameters);

  Future<ResetPasswordModel> resetpassword(ResetPasswordParameters parameters);

=======
import 'package:gymify/modules/auth/data/models/login_model.dart';
import 'package:gymify/modules/auth/data/models/register_model.dart';
import 'package:gymify/modules/auth/data/models/verify_otp_model.dart';
import 'package:gymify/modules/auth/domain/parameters/login_parameters.dart';
import 'package:gymify/modules/auth/domain/parameters/register_parameters.dart';
import 'package:gymify/modules/auth/domain/parameters/verify_otp_parameters.dart';

abstract class AuthDataSource {
  Future<LoginModel> login(LoginParameters parameters);
  Future<RegisterModel> register(RegisterParameters parameters);
  Future<VerifyOtpModel> verifyOtp(VerifyOtpParameters parameters);
>>>>>>> b378003 (auth-fix)
}
