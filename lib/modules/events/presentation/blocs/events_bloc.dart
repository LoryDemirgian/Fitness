import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gymify/modules/events/domain/parameters/book_event_parameters.dart';
import 'package:gymify/modules/events/domain/repository/events_repository.dart';
import 'package:gymify/modules/events/presentation/blocs/events_state.dart';

part 'events_event.dart';

class EventsBloc extends Bloc<EventsEvent, EventsState> {
  final EventsRepository repository;
  EventsBloc(this.repository) : super(EventsStateInit()) {
    on<GetEventsEvent>(_getEvents);
    on<BookEvent>(_bookEvent);
  }

  FutureOr<void> _getEvents(GetEventsEvent event, emit) async {
    emit(GetEventsStateLoading());
    final result = await repository.getEvents();
    result.fold(
      (l) => emit(GetEventsStateError(l)),
      (r) => emit(GetEventsStateSuccess(r)),
    );
  }

  FutureOr<void> _bookEvent(BookEvent event, emit) async {
    emit(BookEventStateLoading());
    final result = await repository.bookEvent(
      BookEventParameters(id: event.id),
    );

    result.fold(
      (l) => emit(BookEventStateError(l)),
      (r) => emit(BookEventStateSuccess(r)),
    );
  }
}
