import 'package:garage_spare_parts_application/domain/entity/member_entity.dart';

class MemberModel extends MemberEntity {
  MemberModel({
    required super.id,
    required super.distributorName,
    required super.distributorEmail,
    required super.totalPoints,
    required super.redeemedItem,
    required super.pointsUsed,
    required super.itemShipped,
    required super.message,
  });

  factory MemberModel.fromJson(Map<String, dynamic> json) {
    return MemberModel(
      id: json['id'] ?? 0,
      distributorName: json['distributorName'] ?? '',
      distributorEmail: json['distributorEmail'] ?? '',
      totalPoints: json['totalPoints'] ?? 0,
      redeemedItem: json['redeemedItem'] ?? '',
      pointsUsed: json['pointsUsed'] ?? 0,
      itemShipped: json['itemShipped'] ?? false,
      message: json['message'] ?? '',
    );
  }
}
