import 'package:gymify/core/constants/apis_urls.dart';
import 'package:gymify/core/services/api_services.dart';
import 'package:gymify/core/utils/app_response.dart';
import 'package:gymify/modules/events/data/data_source/events_data_source.dart';
import 'package:gymify/modules/events/data/models/book_event_model.dart';
import 'package:gymify/modules/events/data/models/events_model.dart';
import 'package:gymify/modules/events/domain/parameters/book_event_parameters.dart';

class EventsRemoteDataSourceImp extends EventsDataSource {
  @override
  Future<List<EventsModel>> getEvents() async {
    AppResponse response = await ApiServices().get(ApisUrls().getEvents);
    return response.toList((json) => EventsModel.fromJson(json));
  }

  @override
  Future<BookEventModel> bookEvent(BookEventParameters parameters) async {
    AppResponse response = await ApiServices().post(
      ApisUrls().bookEvent(parameters.id),
    );
    return BookEventModel.fromJson(response.data);
  }
}
