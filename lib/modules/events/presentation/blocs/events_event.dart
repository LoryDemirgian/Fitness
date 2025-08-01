part of "events_bloc.dart";

abstract class EventsEvent {}

class GetEventsEvent extends EventsEvent {}

class BookEvent extends EventsEvent {
  final int id;
  BookEvent(this.id);
}
