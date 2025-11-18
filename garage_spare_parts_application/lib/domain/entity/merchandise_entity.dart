class MerchandiseEntity {
  final int id;
  final String itemName;
  final String itemDescription;
  final int pricePoints;
  final bool inStock;
  final String message;

  const MerchandiseEntity({
    required this.id,
    required this.itemName,
    required this.itemDescription,
    required this.pricePoints,
    required this.inStock,
    required this.message,
  });
}
