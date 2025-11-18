import 'package:garage_spare_parts_application/domain/entity/merchandise_entity.dart';

class MerchandiseModel extends MerchandiseEntity {
  const MerchandiseModel({
    required super.id,
    required super.itemName,
    required super.itemDescription,
    required super.pricePoints,
    required super.inStock,
    required super.message,
  });

  factory MerchandiseModel.fromJson(Map<String, dynamic> json) {
    return MerchandiseModel(
      id: json['id'] ?? 0,
      itemName: json['itemName'] ?? '',
      itemDescription: json['itemDescription'] ?? '',
      pricePoints: json['pricePoints'] ?? 0,
      inStock: json['inStock'] ?? false,
      message: json['message'] ?? '',
    );
  }
}
