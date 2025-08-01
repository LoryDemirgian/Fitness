import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gymify/core/utils/base_state.dart';
import 'package:gymify/modules/users/domain/entities/comment_entity.dart';
import 'package:gymify/modules/users/domain/parameters/get_comment_parameters.dart';
import 'package:gymify/modules/users/domain/repository/users_repository.dart';

part 'comment_event.dart';

class CommentBloc extends Bloc<CommentEvent, BaseState<List<CommentEntity>>> {
  final UsersRepository repository;
  CommentBloc(this.repository) : super(BaseState<List<CommentEntity>>()) {
    on<CommentEvent>(_getComments);
  }

  Future<void> _getComments(CommentEvent event, emit) async {
    emit(state.loading());

    final result = await repository.getComments(
      GetCommentParameters(id: event.id),
    );
    result.fold((l) => emit(state.error(l)), (r) => emit(state.success(r)));
  }
}
