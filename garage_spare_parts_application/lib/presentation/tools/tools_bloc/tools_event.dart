import 'package:equatable/equatable.dart';

abstract class ToolsEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class FetchTools extends ToolsEvent {
  
  FetchTools();

  @override
  List<Object?> get props => [];
}

class SearchToolsEvent extends ToolsEvent {
  final String query;
  final int factoryId;

  SearchToolsEvent({required this.query, required this.factoryId});

  @override
  List<Object?> get props => [query, factoryId];
}

class DeleteToolEvent extends ToolsEvent {
  // final String id;
  // final int factoryId;

  DeleteToolEvent( );

  @override
  List<Object?> get props => [ ];
}

class UpdateToolEvent extends ToolsEvent {
  final String id;
  final String toolName;
  final String toolCategory;
  final String toolType;
  final String toolNature;
  final int quantity;
  final int factoryId;

  UpdateToolEvent({
    required this.id,
    required this.toolName,
    required this.toolCategory,
    required this.toolType,
    required this.toolNature,
    required this.quantity,
    required this.factoryId,
  });

  @override
  List<Object?> get props =>
      [id, toolName, toolCategory, toolType, toolNature, quantity, factoryId];
}

class AddToolEvent extends ToolsEvent {
  final String toolName;
  final String toolType;
  final String toolCategory;
  final int quantity;
  final String toolNature;
  final int factoryId; 

  AddToolEvent({
    required this.toolName,
    required this.toolType,
    required this.toolCategory,
    required this.quantity,
    required this.toolNature,
    required this.factoryId,
  });
}


