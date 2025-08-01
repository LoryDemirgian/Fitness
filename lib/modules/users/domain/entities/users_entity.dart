import 'package:equatable/equatable.dart';

class UsersEntity extends Equatable {
  final int id;
  final String name;
  final int rate;
  final String role;
  final int subscribersCount;
  final String bio;
  final String address;
  final List<CertificatesEntity> certificates;
  final List<ResultEntity> results;
  final List<AchievementEntity> achievements;

  const UsersEntity({
    required this.id,
    required this.name,
    required this.rate,
    required this.role,
    required this.subscribersCount,
    required this.bio,
    required this.address,
    required this.certificates,
    required this.results,
    required this.achievements,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    rate,
    role,
    subscribersCount,
    bio,
    address,
    certificates,
    results,
    achievements,
  ];
}

class CertificatesEntity extends Equatable {
  final String image;
  final String description;

  const CertificatesEntity({required this.image, required this.description});

  @override
  List<Object?> get props => [image, description];
}

class ResultEntity extends Equatable {
  final String image;
  final String description;

  const ResultEntity({required this.image, required this.description});

  @override
  List<Object?> get props => [image, description];
}

class AchievementEntity extends Equatable {
  final String image;
  final String description;

  const AchievementEntity({required this.image, required this.description});
  @override
  List<Object?> get props => [image, description];
}
