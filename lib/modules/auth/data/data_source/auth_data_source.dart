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
}
