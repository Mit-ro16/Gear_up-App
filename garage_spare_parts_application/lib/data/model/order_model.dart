class OrderItemModel {
  final String itemName;
  final int quantity;

  OrderItemModel({
    required this.itemName,
    required this.quantity,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    return OrderItemModel(
      itemName: json["itemName"] ?? "",
      quantity: json["quantity"] ?? 0,
    );
  }
}

class OrderModel {
  final int id;
  final String distributorName;
  final String distributorLocation;
  final List<OrderItemModel> items;
  final String assignedFactoryName;
  final String deliveryStatus;
  final String remarks;

  OrderModel({
    required this.id,
    required this.distributorName,
    required this.distributorLocation,
    required this.items,
    required this.assignedFactoryName,
    required this.deliveryStatus,
    required this.remarks,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json["id"] ?? 0,
      distributorName: json["distributorName"] ?? "",
      distributorLocation: json["distributorLocation"] ?? "",
      items: (json["items"] as List<dynamic>)
          .map((e) => OrderItemModel.fromJson(e))
          .toList(),
      assignedFactoryName: json["assignedFactoryName"] ?? "",
      deliveryStatus: json["deliveryStatus"] ?? "",
      remarks: json["remarks"] ?? "",
    );
  }
}
