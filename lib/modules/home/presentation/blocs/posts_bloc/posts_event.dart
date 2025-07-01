part of 'posts_bloc.dart';

class PostEvent extends Equatable {
  const PostEvent();
  @override
  List<Object?> get props => [];
}

class FetchPostFirstTimeEvent extends PostEvent {
  const FetchPostFirstTimeEvent();
  @override
  List<Object?> get props => [];
}

class LoadMorePostEvent extends PostEvent {
  const LoadMorePostEvent();
  @override
  List<Object?> get props => [];
}

class RefreshPostEvent extends PostEvent {
  const RefreshPostEvent();
  @override
  List<Object?> get props => [];
}
