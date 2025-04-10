import 'dart:async';

import 'package:gymify/core/utils/base_pagination_bloc/pagination_state.dart';
import 'package:gymify/modules/home/domain/entities/item_entity.dart';
import 'package:gymify/modules/home/domain/parameters/items_pagination_parameters.dart';
import 'package:gymify/modules/home/presentation/blocs/items_pagination_bloc/items_pagination_event.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/services/service_locator.dart';
import '../../../../../core/utils/base_pagination_bloc/pagination_bloc.dart';
import '../../../domain/repository/home_repository.dart';


class ItemsPaginationBloc extends PaginationBloc<ItemsPaginationEvent, ItemEntity> {
  final HomeRepository homeRepository;

  ItemsPaginationBloc(this.homeRepository) : super(initialMaxResultCount: 8) {
    on<GetItemsPaginationEvent>(fetchDataFirstTime, transformer: restartable());
    on<GetMoreItemsPaginationEvent>(loadMoreData, transformer: restartable());
    on<RefreshItemsPaginationEvent>(refresh, transformer: restartable());
  }

  @override
  FutureOr<void> fetchDataFirstTime(ItemsPaginationEvent event, Emitter<PaginationState<List<ItemEntity>>> emit) async{
    emit(state.loading());
    final result = await homeRepository.fetchPaginationData(ItemsPaginationParameters(skipCount: state.skipCount, maxResultCount: state.maxResultCount));
    logger.d("============ Fetch Data =============== \n skipCount: ${state.skipCount} \n maxResultCount: ${state.maxResultCount}");
    handleResult(result, emit);
  }

  @override
  FutureOr<void> loadMoreData(ItemsPaginationEvent event, Emitter<PaginationState<List<ItemEntity>>> emit) async{
    final result = await homeRepository.fetchPaginationData(ItemsPaginationParameters(skipCount: state.skipCount, maxResultCount: state.maxResultCount));
    logger.d("============ Load More =============== \n skipCount: ${state.skipCount} \n maxResultCount: ${state.maxResultCount}");
    handleResult(result, emit);
  }

  @override
  FutureOr<void> refresh(ItemsPaginationEvent event, Emitter<PaginationState<List<ItemEntity>>> emit) async{
    emit(state.refresh());
    logger.d("============ Refresh State =============== \n skipCount: ${state.skipCount} \n maxResultCount: ${state.maxResultCount}");
  }


}
