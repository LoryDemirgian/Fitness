import 'package:gymify/modules/home/domain/entities/ads_entity.dart';

class AdsModel extends AdsEntity {
  const AdsModel({required super.id, required super.image});

  factory AdsModel.fromJson(Map<String, dynamic> json) {
    return AdsModel(id: json["id"], image: json["media_url"]);
  }
}
