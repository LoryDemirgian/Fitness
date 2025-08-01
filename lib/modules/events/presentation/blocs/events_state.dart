import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:gymify/core/errors/failure.dart';
import 'package:gymify/modules/events/domain/entities/book_event_entity.dart';
import 'package:gymify/modules/events/domain/entities/events_entity.dart';

abstract class EventsState extends Equatable {}

class EventsStateInit extends EventsState {
  @override
  List<Object?> get props => [];
}

class GetEventsStateLoading extends EventsState {
  @override
  List<Object?> get props => [];
}

class GetEventsStateError extends EventsState {
  final Failure failure;
  GetEventsStateError(this.failure);

  @override
  List<Object?> get props => [failure];
}

class GetEventsStateSuccess extends EventsState {
  final List<EventsEntity> data;
  GetEventsStateSuccess(this.data);

  @override
  List<Object?> get props => [data];
}

class BookEventStateLoading extends EventsState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class BookEventStateError extends EventsState {
  final Failure failure;
  BookEventStateError(this.failure);
  @override
  List<Object?> get props => [failure];
}

class BookEventStateSuccess extends EventsState {
  final BookEventEntity data;
  BookEventStateSuccess(this.data);
  @override
  // TODO: implement props
  List<Object?> get props => [data];
}
