import 'package:gymify/core/core_models/entities/message_response_entity.dart';

class MessageResponseModel extends MessageResponseEntity {
  const MessageResponseModel({required super.message});

  factory MessageResponseModel.fromJson(Map<String, dynamic> json) {
    return MessageResponseModel(message: json["message"]);
  }
}
