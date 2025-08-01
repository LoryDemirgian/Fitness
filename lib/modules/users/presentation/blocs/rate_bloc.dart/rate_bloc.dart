import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gymify/core/core_models/entities/message_response_entity.dart';
import 'package:gymify/core/utils/base_state.dart';
import 'package:gymify/modules/users/domain/parameters/rate_parameters.dart';
import 'package:gymify/modules/users/domain/repository/users_repository.dart';

part 'rate_event.dart';

class RateBloc extends Bloc<RateEvent, BaseState<MessageResponseEntity>> {
  final UsersRepository repository;
  RateBloc(this.repository) : super(BaseState<MessageResponseEntity>()) {
    on<RateEvent>(_rate);
  }

  Future<void> _rate(RateEvent event, emit) async {
    emit(state.loading());
    final result = await repository.rate(
      RateParameters(score: event.score, comment: event.comment, id: event.id),
    );
    result.fold((l) => emit(state.error(l)), (r) => emit(state.success(r)));
  }
}
