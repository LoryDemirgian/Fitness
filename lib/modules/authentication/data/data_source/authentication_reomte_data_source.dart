import 'package:gymify/core/services/cache_storage_services.dart';
import 'package:gymify/modules/authentication/data/data_source/Authentication_data_source.dart';
import 'package:gymify/modules/authentication/data/models/signup_model.dart';
import '../../../../core/constants/apis_urls.dart';
import '../../../../core/services/api_services.dart';
import '../../../../core/utils/app_response.dart';
import '../../domain/parameters/signup_parameters.dart';
import '../../domain/parameters/verifyotp_parameters.dart';
import '../models/verification/verifyotpmodel.dart';

class AuthenticationRemoteDataSourceImp extends AuthenticationDataSource {
  @override
  Future<SignUpModel> SignUp(SignUpParameters parameters) async {
    try {
      AppResponse response = await ApiServices().post(
        ApisUrls().test,
        data: parameters.toJson(),
      );

      // Handle case where response.data is null
      if (response.data == null) {
        throw Exception("API response is null");
      }

      // Print for debugging
      print("📦 Full API response: ${response.data}");

      return SignUpModel.fromJson(response.data);
    } catch (e) {
      print("🚨 SignUp error: $e");
      rethrow; // Preserve the original error
    }
  }

  @override
  Future<VerifyOtpModel> verifyOtp(VerifyOtpParameters parameters) async {
    final response = await ApiServices().post(
      ApisUrls().verifyOtp,
      data: parameters.toJson(),
    );

    if (response.data == null) {
      throw Exception("API response is null");
    }

    print("API Response: ${response.data}"); // Add this line
    return VerifyOtpModel.fromJson(response.data);
  }
}



