class SignUpModel {
  final String? message;
  final Map<String, dynamic>? errors;
  final bool success;

  SignUpModel({
    this.message,
    this.errors,
    required this.success,
  });

  factory SignUpModel.fromJson(Map<String, dynamic> json) {
    try {
      final success = json['success'] ?? false;
      final data = json['data'];

      // If no data field, return empty model
      if (data == null) {
        return SignUpModel(success: success);
      }

      // Handle message case
      if (data['message'] != null) {
        return SignUpModel(
          message: data['message'],
          success: success,
        );
      }

      // Handle errors case
      if (data['errors'] != null) {
        return SignUpModel(
          errors: data['errors'],
          success: success,
        );
      }

      // Default case
      return SignUpModel(success: success);
    } catch (e) {
      print("🚨 SignUpModel parsing error: $e");
      return SignUpModel(success: false);
    }
  }
}
//
