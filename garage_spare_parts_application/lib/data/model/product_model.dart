class ProductModel {
  final String id;
  final String productName;
  final String category;
  final String productPrice;
  final int quantity;
  final String factoryName;
  final bool isAvailable;
  final String productImageURL;

  ProductModel({
    required this.id,
    required this.productName,
    required this.category,
    required this.productPrice,
    required this.quantity,
    required this.factoryName,
    required this.isAvailable,
    required this.productImageURL,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json["id"].toString(),
      productName: json["productName"] ?? "",
      category: json["category"] ?? "",
      productPrice: json["productPrice"] ?? "",
      quantity: json["quantity"] ?? 0,
      factoryName: json["factoryName"] ?? "",
      isAvailable: json["isAvailable"] ?? false,
      productImageURL: json["productImageURL"] ?? "",
    );
  }
}
