import 'package:gymify/core/services/cache_storage_services.dart';

/// This class [AppHeaders] identifier represents the headers that can be sent to the server side
/// this class should have all headers in your application
/// [baseHeaders] expresses the base headers used to interact with the server side
///
/// You can also define which headers could be used in the application

class AppHeaders {
  static AppHeaders? _instance;
  AppHeaders._();
  factory AppHeaders() => _instance ??= AppHeaders._();

  // TODO : customize your Header
  Map<String, String> get baseHeaders => {
    "Authorization":
        "Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwOi8vMTkyLjE2OC4yMTguMTY5OjgwMDAvYXBpL2F1dGgvbG9naW4iLCJpYXQiOjE3NTQwNTYxODMsImV4cCI6MTc1NDA1OTc4MywibmJmIjoxNzU0MDU2MTgzLCJqdGkiOiIwaGNmMlFqSmxkSU5PQVByIiwic3ViIjoiOCIsInBydiI6IjIzYmQ1Yzg5NDlmNjAwYWRiMzllNzAxYzQwMDg3MmRiN2E1OTc2ZjcifQ.YXPmbt8tom8AmF2lQ-ONpDnQhZmpt014qbC9jL_kKOw ",
    "Content-Type": "application/json",
    "Accept": "*/*",
  };
}
