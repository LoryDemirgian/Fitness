import 'package:equatable/equatable.dart';

class MediaEntity extends Equatable {
  final int id;
  final String url;
  final String type;

  const MediaEntity({required this.id, required this.url, required this.type});

  @override
  // TODO: implement props
  List<Object?> get props => [id, url, type];
}
