import 'package:garage_spare_parts_application/data/model/product_model.dart';

abstract class ProductState {}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductLoaded extends ProductState {
  final List<ProductModel> products;
  ProductLoaded(this.products);
}

class ProductError extends ProductState {
  final String message;
  ProductError(this.message);
}

class ProductAdded extends ProductState {
  final String message;
  ProductAdded(this.message);
}

class ProductUpdated extends ProductState {
  final String message;
  ProductUpdated(this.message);
}

class ProductDeleted extends ProductState {
  final String message;
  ProductDeleted(this.message);
}
