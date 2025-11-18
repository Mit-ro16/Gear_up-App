class MemberEntity {

  MemberEntity({
    required this.id,
    required this.distributorName,
    required this.distributorEmail,
    required this.totalPoints,
    required this.redeemedItem,
    required this.pointsUsed,
    required this.itemShipped,
    required this.message,
  });
  final int id;
  final String distributorName;
  final String distributorEmail;
  final int totalPoints;
  final String redeemedItem;
  final int pointsUsed;
  final bool itemShipped;
  final String message;
}
