import 'package:gymify/core/services/cache_storage_services.dart';
import 'package:gymify/modules/auth/data/data_source/auth_data_source.dart';
import '../../../../core/constants/apis_urls.dart';
import '../../../../core/services/api_services.dart';
import '../../../../core/utils/app_response.dart';
import '../../domain/parameters/forgotpasswordparameters.dart';
import '../../domain/parameters/resetpassword_parameters.dart';
import '../../domain/parameters/signup_parameters.dart';
import '../../domain/parameters/verifyotp_parameters.dart';
import '../models/forgotpassword_model.dart';
import '../models/resetpassword_model.dart';
import '../models/signup_model.dart' show SignUpModel;
import '../models/verifyotpmodel.dart';

class AuthRemoteDataSourceImp extends AuthDataSource {

  @override
  Future<SignUpModel> SignUp(SignUpParameters parameters) async {
    AppResponse response = await ApiServices().post(
      ApisUrls().signup,
      data: parameters.toJson(),
    );

    print("👤 SignUp Response: ${response.data}");  // Debug log

    // Store the token if available (like in login)
    if (response.data['data']?['access_token'] != null) {
      await CacheStorageServices().setToken(response.data['data']['access_token']);
    }

    return SignUpModel.fromJson(response.data['data']);
  }

  @override
  Future<VerifyOtpModel> verifyOtp(VerifyOtpParameters parameters) async {
    final response = await ApiServices().post(
      ApisUrls().verifyOtp,
      data: parameters.toJson(),
    );

    print("👤 OTP Response: ${response.data}");  // Debug log

    // Store the token if available (like in login)
    if (response.data['data']?['access_token'] != null) {
      await CacheStorageServices().setToken(response.data['data']['access_token']);
    }

   // logger.d("🔐 Verify OTP Response: ${response.data}");
    return VerifyOtpModel.fromJson(response.data['data']);
  }


  @override
  Future<ForgotPasswordModel> ForgotPassword(ForgotPasswordParameters parameters) async {
    AppResponse response = await ApiServices().post(
      ApisUrls().forgotPassword,
      data: parameters.toJson(),
    );

    return ForgotPasswordModel.fromJson(response.data);
  }

  @override
  Future<ResetPasswordModel> resetPassword(ResetPasswordParameters parameters) async {
    AppResponse response = await ApiServices().post(
      ApisUrls().resetPassword,
      data: parameters.toJson(),
    );
    return ResetPasswordModel.fromJson(response.data);
  }
}




