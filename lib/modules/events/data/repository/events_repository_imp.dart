import 'package:dartz/dartz.dart';
import 'package:gymify/core/errors/errors_handler.dart';
import 'package:gymify/core/errors/failure.dart';
import 'package:gymify/modules/events/data/data_source/events_data_source.dart';
import 'package:gymify/modules/events/domain/entities/book_event_entity.dart';
import 'package:gymify/modules/events/domain/entities/events_entity.dart';
import 'package:gymify/modules/events/domain/parameters/book_event_parameters.dart';
import 'package:gymify/modules/events/domain/repository/events_repository.dart';

class EventsRepositoryImp extends EventsRepository {
  final EventsDataSource dataSource;
  EventsRepositoryImp(this.dataSource);
  @override
  Future<Either<Failure, List<EventsEntity>>> getEvents() {
    return ErrorsHandler.handleEither(() => dataSource.getEvents());
  }

  @override
  Future<Either<Failure, BookEventEntity>> bookEvent(
    BookEventParameters parameters,
  ) {
    return ErrorsHandler.handleEither(() => dataSource.bookEvent(parameters));
  }
}
