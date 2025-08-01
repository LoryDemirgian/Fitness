import 'package:dartz/dartz.dart';
import 'package:gymify/core/errors/failure.dart';
import 'package:gymify/modules/events/domain/entities/book_event_entity.dart';
import 'package:gymify/modules/events/domain/entities/events_entity.dart';
import 'package:gymify/modules/events/domain/parameters/book_event_parameters.dart';

abstract class EventsRepository {
  Future<Either<Failure, List<EventsEntity>>> getEvents();
  Future<Either<Failure, BookEventEntity>> bookEvent(
    BookEventParameters parameters,
  );
}
