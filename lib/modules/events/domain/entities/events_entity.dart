import 'package:equatable/equatable.dart';
import 'package:gymify/modules/events/domain/entities/media_event_entity.dart';

class EventsEntity extends Equatable {
  final int id;
  final String title;
  final String description;
  final String type;
  final String prize;
  final List<MediaEventEntity> media;

  const EventsEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.prize,
    required this.media,
  });

  @override
  List<Object?> get props => [id, title, description, type, prize, media];
}
