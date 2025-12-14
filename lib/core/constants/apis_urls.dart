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
  //final String _baseUrl = 'http://127.0.0.1:8000';
  //final String _baseUrl = 'http://192.168.1.3:8000';
  final String _baseUrl = 'http://10.0.2.2:8000';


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
  String get getEvents => "$_baseApiUrl/events/all";
  String getPosts(int page) => "$_baseApiUrl/posts?page=$page";
  String bookEvent(int id) => "$_baseApiUrl/event/$id/book";
  String rate(int id) => "$_baseApiUrl/users/$id/rate";
  String get getUsers => "$_baseApiUrl/users/filter";
  String getComments(int id) => "$_baseApiUrl/users/$id/comments";
  String get getExercisesToDay => "$_baseApiUrl/exercises/by-date";
  String getExercisesWeek(String day) =>
      "$_baseApiUrl/exercises/days?day_of_week=$day";
  String getExercisesDate(String date) =>
      "$_baseApiUrl/exercises/days?day_of_month=$date";
  String getMeal(String meal) =>
      "$_baseApiUrl/nutrition/today-meals?title=$meal";
  String get getMusic => "$_baseApiUrl/tracks";
}
