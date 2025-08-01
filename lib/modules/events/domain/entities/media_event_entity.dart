import 'package:equatable/equatable.dart';

class MediaEventEntity extends Equatable {
  final int id;
  final String file;
  final String type;

  const MediaEventEntity({
    required this.id,
    required this.file,
    required this.type,
  });

  @override
  // TODO: implement props
  List<Object?> get props => [id, file, type];
}
