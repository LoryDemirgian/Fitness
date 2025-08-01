import 'package:gymify/modules/users/domain/entities/users_entity.dart';

class UsersModel extends UsersEntity {
  const UsersModel({
    required super.id,
    required super.name,
    required super.rate,
    required super.role,
    required super.subscribersCount,
    required super.bio,
    required super.address,
    required super.certificates,
    required super.results,
    required super.achievements,
  });

  factory UsersModel.fromJson(Map<String, dynamic> json) {
    return UsersModel(
      id: json["id"],
      name: json["name"],
      rate: json["rating"] ?? 50,
      role: json["role"],
      subscribersCount: json["subscribers_count"] ?? 10,
      bio: json["bio"],
      address: json["address"],
      certificates:
          (json["certificates"] as List<dynamic>)
              .map((e) => CertificateModel.fromJson(e))
              .toList(),
      results:
          (json["results"] as List<dynamic>)
              .map((e) => ResultModel.fromJson(e))
              .toList(),
      achievements:
          (json["achievements"] as List<dynamic>)
              .map((e) => AchievementModel.fromJson(e))
              .toList(),
    );
  }
}

class CertificateModel extends CertificatesEntity {
  const CertificateModel({required super.image, required super.description});

  factory CertificateModel.fromJson(Map<String, dynamic> json) {
    return CertificateModel(
      image: json["image"],
      description: json["description"],
    );
  }
}

class ResultModel extends ResultEntity {
  const ResultModel({required super.image, required super.description});

  factory ResultModel.fromJson(Map<String, dynamic> json) {
    return ResultModel(image: json["image"], description: json["description"]);
  }
}

class AchievementModel extends AchievementEntity {
  const AchievementModel({required super.image, required super.description});

  factory AchievementModel.fromJson(Map<String, dynamic> json) {
    return AchievementModel(
      image: json["image"],
      description: json["description"],
    );
  }
}
