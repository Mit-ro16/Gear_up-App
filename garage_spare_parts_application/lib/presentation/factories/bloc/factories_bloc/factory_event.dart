import 'package:garage_spare_parts_application/domain/entity/factory_entity.dart';

abstract class FactoryEvent {}

class FetchFactories extends FactoryEvent {}

class CreateFactoryEvent extends FactoryEvent {
  CreateFactoryEvent(this.factory);
  final FactoryEntity factory;
}

class UpdateFactoryEvent extends FactoryEvent {
  UpdateFactoryEvent(this.id, this.factory);
  final int id;
  final FactoryEntity factory;
}

class DeleteFactoryEvent extends FactoryEvent {
  DeleteFactoryEvent(this.id);
  final int id;
}

class SearchFactoriesEvent extends FactoryEvent {
  SearchFactoriesEvent(this.query);
  final String query;
}
