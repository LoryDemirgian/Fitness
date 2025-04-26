import 'dart:convert';

import 'package:flutter/services.dart';

import '../utils/print_log.dart';

/// class [ApisUrls] contains all URLs to external services, services,
/// or APIs, according to the following figure
///
/// add new APIs URL in this way:
/// EX:  String get {verb}featureName => '$_baseApiUrl/{route}';

class ApisUrls {
  static ApisUrls? _instance;
  ApisUrls._();
  factory ApisUrls() => _instance ??= ApisUrls._();

  late String _baseUrl;

  Future<void> initBaseUrl() async {
    try {
      final String contents = await rootBundle.loadString(
          'assets/config.json'); // TODO: also implement baseUrl in asset/config.json
      final Map<String, dynamic> data = json.decode(contents);
      final String baseUrl = data['baseUrl'];
      _baseUrl = baseUrl;
      printLog("Base URL: $_baseUrl");
    } catch (e) {
      printLog("Error in base url init: $e");
      _baseUrl = 'http://127.0.0.1:8000/api'; // TODO: implement your url
    }
  }

  /// [_baseUrl] base server url

  /// [_baseApiUrl] base API url
  String get _baseApiUrl => _baseUrl;

  /// [_baseImagesUrl] base Images Url
  String get _baseImagesUrl => '$_baseUrl/uploads';
  String baseImagesUrl(String url) => '$_baseImagesUrl/$url';

  /// Auth Feature APIs
  //String get login => '$_baseApiUrl/auth/login';
 // String get register => '$_baseApiUrl/auth/signUp';
  String get signup => '$_baseApiUrl/auth/register/send-otp';
  String get verifyOtp => '$_baseApiUrl/auth/register/verify';
  String get forgotPassword=> '$_baseApiUrl/auth/forgot-password';
  String get resetPassword=> '$_baseApiUrl/auth/reset-password';

  String get refreshToken =>
      '$_baseApiUrl/auth/refreshToken'; // TODO: implement your refresh token end point

  /// Category Feature APIs
  String getCategories(String id) =>
      '$_baseApiUrl/categories/section/$id?lang=en';
}
