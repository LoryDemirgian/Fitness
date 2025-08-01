import 'package:equatable/equatable.dart';

class MusicEntity extends Equatable {
  final int id;
  final String title;
  final String fileUrl;
  final String image;

  const MusicEntity({
    required this.id,
    required this.title,
    required this.fileUrl,
    required this.image,
  });

  @override
  List<Object?> get props => [id, title, fileUrl, image];
}
