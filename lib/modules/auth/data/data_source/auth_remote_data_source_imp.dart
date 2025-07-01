import 'package:gymify/core/constants/apis_urls.dart';
import 'package:gymify/core/services/api_services.dart';
import 'package:gymify/core/services/cache_storage_services.dart';
import 'package:gymify/core/utils/app_response.dart';
import 'package:gymify/modules/auth/data/data_source/auth_data_source.dart';
import 'package:gymify/modules/auth/data/models/login_model.dart';
import 'package:gymify/modules/auth/data/models/register_model.dart';
import 'package:gymify/modules/auth/data/models/verify_otp_model.dart';
import 'package:gymify/modules/auth/domain/parameters/login_parameters.dart';
import 'package:gymify/modules/auth/domain/parameters/register_parameters.dart';
import 'package:gymify/modules/auth/domain/parameters/verify_otp_parameters.dart';

class AuthRemoteDataSourceImp extends AuthDataSource {
  @override
  Future<LoginModel> login(LoginParameters parameters) async {
    AppResponse response = await ApiServices().post(
      ApisUrls().login,
      data: parameters.toJson(),
    );
    await CacheStorageServices().setToken(
      response.data["data"]["access_token"],
    );
    return LoginModel.fromJson(response.data["data"]);
  }

  @override
  Future<RegisterModel> register(RegisterParameters parameters) async {
    AppResponse response = await ApiServices().post(
      ApisUrls().register,
      data: parameters.toJson(),
    );

    return RegisterModel.fromJson(response.data["data"]);
  }

  @override
  Future<VerifyOtpModel> verifyOtp(VerifyOtpParameters parameters) async {
    AppResponse response = await ApiServices().post(
      ApisUrls().verifyOtp,
      data: parameters.toJson(),
    );
    await CacheStorageServices().setToken(response.data["access_token"]);
    return VerifyOtpModel.fromJson(response.data["data"]["user"]);
  }
}
