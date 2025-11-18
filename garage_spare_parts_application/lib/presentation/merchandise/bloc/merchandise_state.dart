import 'package:garage_spare_parts_application/domain/entity/merchandise_entity.dart';

abstract class MerchandiseState {}

class MerchandiseInitial extends MerchandiseState {}

class MerchandiseLoading extends MerchandiseState {}

class MerchandiseLoaded extends MerchandiseState {
  final List<MerchandiseEntity> items;
  MerchandiseLoaded(this.items);
}

class MerchandiseError extends MerchandiseState {
  final String message;
  MerchandiseError(this.message);
}

class MerchandiseAdded extends MerchandiseState {
  final String message;
  MerchandiseAdded(this.message);
}

class MerchandiseUpdated extends MerchandiseState {
  final String message;
  MerchandiseUpdated(this.message);
}

class MerchandiseDeleted extends MerchandiseState {
  final String message;
  MerchandiseDeleted(this.message);
}


