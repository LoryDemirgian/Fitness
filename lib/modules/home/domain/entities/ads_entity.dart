import 'package:equatable/equatable.dart';

class AdsEntity extends Equatable {
  final int id;
  final String image;

  const AdsEntity({required this.id, required this.image});

  @override
  // TODO: implement props
  List<Object?> get props => [id, image];
}
