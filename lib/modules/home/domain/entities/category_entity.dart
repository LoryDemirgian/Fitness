import 'package:equatable/equatable.dart';

class CategoryEntity extends Equatable {
  final String id;
  final String name;
  final String photoUrl;

  const CategoryEntity({
    required this.id,
    required this.name,
    required this.photoUrl,
  });

  @override
  List<Object?> get props => [id, name, photoUrl];
}
