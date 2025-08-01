import 'package:equatable/equatable.dart';

class GetCommentParameters extends Equatable {
  final int id;

  const GetCommentParameters({required this.id});
  
  @override
  // TODO: implement props
  List<Object?> get props => [id];
}
