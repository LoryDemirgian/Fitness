class ForgotPasswordModel {
  final bool success;
  final String message;

  const ForgotPasswordModel({
    required this.success,
    required this.message,
  });

  factory ForgotPasswordModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] ?? {};
    return ForgotPasswordModel(
      success: data['success'] ?? false,
      message: data['message'] ?? json['message'] ?? 'Unknown response',
    );
  }
}