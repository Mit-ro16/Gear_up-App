import 'package:garage_spare_parts_application/domain/entity/factory_entity.dart';

class FactoryModel extends FactoryEntity {
  FactoryModel({
    required super.id,
    required super.factoryName,
    required super.city,
    required super.address,
  });
  factory FactoryModel.fromJson(Map<String, dynamic> json) {
    return FactoryModel(
      id: (json['id'] is int)
          ? json['id']
          : int.tryParse(json['id'].toString()) ?? 0,
      factoryName: json['factoryName'] ?? "",
      city: json['city'] ?? "",
      address: json['address'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "factoryName": factoryName,
      "city": city,
      "address": address,
    };
  }
}
