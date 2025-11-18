import 'package:equatable/equatable.dart';

abstract class ProductEvent extends Equatable {
  @override
  List<Object?> get props => [];
}


class FetchProducts extends ProductEvent {
  final int factoryId;
  FetchProducts({required this.factoryId});

  @override
  List<Object?> get props => [factoryId];
}


class SearchProductsEvent extends ProductEvent {
  final String query;
  final int factoryId;

  SearchProductsEvent({
    required this.query,
    required this.factoryId,
  });

  @override
  List<Object?> get props => [query, factoryId];
}


class AddProductEvent extends ProductEvent {
  final Map<String, dynamic> body;

  AddProductEvent({required this.body});

  @override
  List<Object?> get props => [body];
}


class UpdateProductEvent extends ProductEvent {
  final int id;
  final Map<String, dynamic> body;
  final int factoryId;

  UpdateProductEvent({
    required this.id,
    required this.body,
    required this.factoryId,
  });

  @override
  List<Object?> get props => [id, body, factoryId];
}

// ✅ Delete
class DeleteProductEvent extends ProductEvent {
  final int id;
  final int factoryId;

  DeleteProductEvent({
    required this.id,
    required this.factoryId,
  });

  @override
  List<Object?> get props => [id, factoryId];
}
