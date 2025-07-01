/// class [ApisUrls] contains all URLs to external services, services,
/// or APIs, according to the following figure
///
/// add new APIs URL in this way:
/// EX:  String get {verb}featureName => '$_baseApiUrl/{route}';
library;

class ApisUrls {
  static ApisUrls? _instance;
  ApisUrls._();
  factory ApisUrls() => _instance ??= ApisUrls._();

  /// [_baseUrl] base server url
  final String _baseUrl = 'http://192.168.1.106:8000';

  /// [_baseApiUrl] base API url
  String get _baseApiUrl => '$_baseUrl/api';

  /// [_baseImagesUrl] base Images Url
  String get _baseImagesUrl => '$_baseUrl/storage';
  String baseImagesUrl(String url) => '$_baseImagesUrl/$url';

  /// Auth Feature APIs
  String get login => '$_baseApiUrl/auth/login';
  String get register => '$_baseApiUrl/auth/register/send-otp';
  String get verifyOtp => '$_baseApiUrl/auth/register/verify';
  String get getAds => "$_baseApiUrl/ads/all";
  String getPosts(int page) => "$_baseApiUrl/posts?page=$page";
  // String get refreshToken =>
  //     '$_baseApiUrl/auth/refreshToken'; // TODO: implement your refresh token end point
}
