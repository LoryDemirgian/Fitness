import 'dart:convert';

import 'package:gymify/core/services/cache_storage_services.dart';
import 'package:gymify/modules/auth/data/data_source/auth_data_source.dart';
import '../../../../core/constants/apis_urls.dart';
import '../../../../core/services/api_services.dart';
import '../../../../core/services/service_locator.dart';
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
  Future<void> signup(SignUpParameters parameters) async {
    await ApiServices().post(ApisUrls().signup, data: parameters.toJson());
  }

  @override

  Future<void> forgetpassword(ForgotPasswordParameters parameters) async {
    await ApiServices().post(
        ApisUrls().forgotPassword, data: parameters.toJson());
  }

  @override
  Future<VerifyOtpModel> verifyotp(VerifyOtpParameters parameters) async {
    final response = await ApiServices().post(
      ApisUrls().verifyOtp,
      data: parameters.toJson(),
    );
    return VerifyOtpModel.fromJson(response.data['data']);
  }

  @override
  Future<ResetPasswordModel> resetpassword(
      ResetPasswordParameters parameters) async {
    AppResponse response = await ApiServices().post(
      ApisUrls().resetPassword,
      data: parameters.toJson(),
    );
    return ResetPasswordModel.fromJson(response.data);
  }
}
