class VerifyOtpModel {
  final bool status;
  final String message;
  final UserModel? user;
  final String? accessToken;
  final String? tokenType;
  final int? expiresIn;

  VerifyOtpModel({
    required this.status,
    required this.message,
     this.user,
     this.accessToken,
    this.tokenType,
     this.expiresIn,
  });

/*
  factory VerifyOtpModel.fromJson(Map<String, dynamic> json) {
    final data = json['data']??{};
    final userJson = data['user'];
    final UserModel? user = userJson != null ? UserModel.fromJson(userJson) : null;
    return VerifyOtpModel(
      status: data['status'] ?? false,
      message: data['message'] ??  json['message'] ?? 'Unknown response',
      user: user,
      accessToken: data['access_token'],
      tokenType: data['token_type'],
      expiresIn: data['expires_in'],
    );
  }
*/
  factory VerifyOtpModel.fromJson(Map<String, dynamic> json) {
    final userJson = json['user'];
    final UserModel? user = userJson != null ? UserModel.fromJson(userJson) : null;

    return VerifyOtpModel(
      status: json['status'] ?? false,
      message: json['message'] ?? 'Unknown response',
      user: user,
      accessToken: json['access_token'],
      tokenType: json['token_type'],
      expiresIn: json['expires_in'],
    );
  }

}

class UserModel {
  final String name;
  final String email;
  final String phone;
  final DateTime updatedAt;
  final DateTime createdAt;
  final int id;

  UserModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.updatedAt,
    required this.createdAt,
    required this.id,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    name: json['name'] ?? '',
    email: json['email'] ?? '',
    phone: json['phone'] ?? '',
    updatedAt: DateTime.parse(json['updated_at']?? DateTime.now().toString()),
    createdAt: DateTime.parse(json['created_at']?? DateTime.now().toString()),
    id: json['id']??0,
  );



}
//