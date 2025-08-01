import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gymify/core/utils/base_state.dart';
import 'package:gymify/modules/music/domain/entities/music_entity.dart';
import 'package:gymify/modules/music/domain/repository/music_repository.dart';

part 'music_event.dart';

class MusicBloc extends Bloc<MusicEvent, BaseState<List<MusicEntity>>> {
  final MusicRepository repository;
  MusicBloc(this.repository) : super(BaseState<List<MusicEntity>>()) {
    on<GetMusicEvent>(_getMusic);
  }

  Future<void> _getMusic(GetMusicEvent event, emit) async {
    emit(state.loading());
    final result = await repository.getMusic();
    result.fold((l) => emit(state.error(l)), (r) => emit(state.success(r)));
  }
}
