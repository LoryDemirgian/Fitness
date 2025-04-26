import '../../domain/parameters/forgotpasswordparameters.dart';
import '../../domain/parameters/resetpassword_parameters.dart';
import '../../domain/parameters/signup_parameters.dart';
import '../../domain/parameters/verifyotp_parameters.dart';
import '../models/forgotpassword_model.dart';
import '../models/resetpassword_model.dart';
import '../models/signup_model.dart';
import '../models/verifyotpmodel.dart';

abstract class AuthDataSource {
 // Future<void> SignUpModel(SignUpParameters parameters);
 /// function name  in camel case  first char is lower
 ///edit another function 
   Future<void> signup(SignUpParameters parameters);

  Future<VerifyOtpModel> verifyotp(VerifyOtpParameters parameters);

   Future<void> forgetpassword(ForgotPasswordParameters parameters);

  Future<ResetPasswordModel> resetpassword(ResetPasswordParameters parameters);

}
