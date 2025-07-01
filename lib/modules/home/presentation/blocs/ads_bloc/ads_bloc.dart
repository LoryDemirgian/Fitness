import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gymify/core/utils/base_state.dart';
import 'package:gymify/modules/home/domain/entities/ads_entity.dart';
import 'package:gymify/modules/home/domain/repository/home_repository.dart';

part 'ads_event.dart';

class AdsBloc extends Bloc<AdsEvent, BaseState<List<AdsEntity>>> {
  final HomeRepository homeRepository;
  AdsBloc(this.homeRepository) : super(BaseState<List<AdsEntity>>()) {
    on<FetchAdsEvent>(_fetchAds);
  }

  Future<void> _fetchAds(FetchAdsEvent event, emit) async {
    emit(state.loading());
    final result = await homeRepository.getAds();
    result.fold((l) => emit(state.error(l)), (r) => emit(state.success(r)));
  }
}
