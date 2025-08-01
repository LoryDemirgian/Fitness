import 'package:dartz/dartz.dart';
import 'package:gymify/core/errors/failure.dart';
import 'package:gymify/modules/music/domain/entities/music_entity.dart';

abstract class MusicRepository {
  Future<Either<Failure, List<MusicEntity>>> getMusic();
}
