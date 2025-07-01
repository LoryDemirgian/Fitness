import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gymify/core/utils/base_pagination_bloc/pagination_bloc.dart';
import 'package:gymify/core/utils/base_pagination_bloc/pagination_state.dart';
import 'package:gymify/modules/home/domain/entities/post_entity.dart';
import 'package:gymify/modules/home/domain/parameters/post_parameters.dart';
import 'package:gymify/modules/home/domain/repository/home_repository.dart';
part 'posts_event.dart';

class PostsBloc extends PaginationBloc<PostEvent, PostEntity> {
  final HomeRepository homeRepository;
  PostsBloc(this.homeRepository) : super(currentPage: 1, maxResultCount: 10) {
    on<FetchPostFirstTimeEvent>(fetchDataFirstTime, transformer: restartable());
    on<LoadMorePostEvent>(loadMoreData, transformer: restartable());
    on<RefreshPostEvent>(refresh, transformer: restartable());
  }
  @override
  FutureOr<void> fetchDataFirstTime(
    PostEvent event,
    Emitter<PaginationState<List<PostEntity>>> emit,
  ) async {
    event as FetchPostFirstTimeEvent;
    emit(state.loading());
    final result = await homeRepository.getPosts(
      PostParameters(state.currentPage),
    );
    handleResult(result, emit);
  }

  @override
  FutureOr<void> loadMoreData(
    event,
    Emitter<PaginationState<List<PostEntity>>> emit,
  ) async {
    event as LoadMorePostEvent;
    emit(state.loading());
    final result = await homeRepository.getPosts(
      PostParameters(state.currentPage),
    );
    handleResult(result, emit);
  }

  @override
  FutureOr<void> refresh(
    event,
    Emitter<PaginationState<List<PostEntity>>> emit,
  ) async {
    event as RefreshPostEvent;
    emit(state.loading());
  }
}
