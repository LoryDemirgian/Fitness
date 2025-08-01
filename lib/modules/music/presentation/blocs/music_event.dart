part of 'music_bloc.dart';

sealed class MusicEvent extends Equatable {}

class GetMusicEvent extends MusicEvent {
  @override
  List<Object?> get props => [];
}
