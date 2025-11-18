class ToolModel {
  final String id;
  final String toolName;
  final String toolCategory;
  final String toolType;
  final String toolNature;
  final String factoryName;
  final int quantity;

  ToolModel({
    required this.id,
    required this.toolName,
    required this.toolCategory,
    required this.toolType,
    required this.toolNature,
    required this.factoryName,
    required this.quantity,
  });

  factory ToolModel.fromJson(Map<String, dynamic> json) {
    return ToolModel(
      id: json["id"]?.toString() ?? "",  
      toolName: json["toolName"] ?? "",
      toolCategory: json["toolCategory"] ?? "",
      toolType: json["toolType"] ?? "",
      toolNature: json["toolNature"] ?? "",
      factoryName: json["factoryName"] ?? "",
      quantity: json["quantity"] ?? 0,
    );
  }
}
