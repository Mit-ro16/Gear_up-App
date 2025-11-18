abstract class FactoriesState {}

class FactoriesInitial extends FactoriesState {}

class FactoriesLoading extends FactoriesState {}

class FactoriesLoaded extends FactoriesState {
  FactoriesLoaded(this.factories);
  final List factories;
}

class FactoriesError extends FactoriesState {
  FactoriesError(this.message);
  final String message;
}

class FactoryCreated extends FactoriesState {
  FactoryCreated(this.message);
  final String message;
}

class FactoryUpdated extends FactoriesState {
  FactoryUpdated(this.message);
  final String message;
}

class FactoryDeleted extends FactoriesState {
  FactoryDeleted(this.message);
  final String message;
}

