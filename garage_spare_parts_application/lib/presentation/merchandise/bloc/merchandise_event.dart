abstract class MerchandiseEvent {}

class FetchMerchandiseEvent extends MerchandiseEvent {}

class AddMerchandiseEvent extends MerchandiseEvent {
  final String itemName;
  final String itemDescription;
  final int pricePoints;
  final bool inStock;

  AddMerchandiseEvent({
    required this.itemName,
    required this.itemDescription,
    required this.pricePoints,
    required this.inStock,
  }); 
}

class UpdateMerchandiseEvent extends MerchandiseEvent {
  final int id;
  final String itemName;
  final String itemDescription;
  final int pricePoints;
  final bool inStock;

  UpdateMerchandiseEvent({
    required this.id,
    required this.itemName,
    required this.itemDescription,
    required this.pricePoints,
    required this.inStock,
  });
}

class DeleteMerchandiseEvent extends MerchandiseEvent {
  final int id;

  DeleteMerchandiseEvent(this.id);
}


