import 'package:dartz/dartz.dart';
import 'package:gymify/core/errors/errors_handler.dart';
import 'package:gymify/core/errors/failure.dart';
import 'package:gymify/modules/music/data/data_source/music_data_source.dart';
import 'package:gymify/modules/music/domain/entities/music_entity.dart';
import 'package:gymify/modules/music/domain/repository/music_repository.dart';

class MusicRepositoryImp extends MusicRepository {
  final MusicDataSource dataSource;
  MusicRepositoryImp(this.dataSource);
  @override
  Future<Either<Failure, List<MusicEntity>>> getMusic() {
    return ErrorsHandler.handleEither(() => dataSource.getSongs());
  }
}
