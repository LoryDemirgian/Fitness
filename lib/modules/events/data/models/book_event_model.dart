import 'package:gymify/modules/events/domain/entities/book_event_entity.dart';

class BookEventModel extends BookEventEntity {
  const BookEventModel({required super.message});

  factory BookEventModel.fromJson(Map<String, dynamic> json) {
    return BookEventModel(message: json["message"]);
  }
}
