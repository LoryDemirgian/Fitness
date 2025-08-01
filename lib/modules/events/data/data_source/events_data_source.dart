import 'package:gymify/modules/events/data/models/book_event_model.dart';
import 'package:gymify/modules/events/data/models/events_model.dart';
import 'package:gymify/modules/events/domain/parameters/book_event_parameters.dart';

abstract class EventsDataSource {
  Future<List<EventsModel>> getEvents();
  Future<BookEventModel> bookEvent(BookEventParameters parameters);
}
