import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/domain/usecase/factory_usecases/create_factory_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/factory_usecases/get_all_factories_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/factory_usecases/search_factory_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/factory_usecases/update_factory_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/factory_usecases/delete_factory_usecase.dart';

import 'factory_state.dart';
import 'factory_event.dart';

class FactoryBloc extends Bloc<FactoryEvent, FactoriesState> {

  FactoryBloc(
    this.getAllFactories,
    this.createFactory,
    this.updateFactory,
    this.deleteFactory,
    this.searchFactories,
  ) : super(FactoriesInitial()) {


    
    on<FetchFactories>((event, emit) async {
      emit(FactoriesLoading());
      final result = await getAllFactories();

      result.fold(
        (failure) => emit(FactoriesError(failure.message)),
        (factories) => emit(FactoriesLoaded(factories)),
      );
    });


    
    on<CreateFactoryEvent>((event, emit) async {
      emit(FactoriesLoading());

      final result = await createFactory(
        factoryName: event.factory.factoryName,
        city: event.factory.city,
        address: event.factory.address,
      );

      result.fold(
        (failure) => emit(FactoriesError(failure.message)),
        (message) => emit(FactoryCreated(message)),
      );
    });


    
    on<UpdateFactoryEvent>((event, emit) async {
      emit(FactoriesLoading());

      final result = await updateFactory(
        id: event.id,
        factoryName: event.factory.factoryName,
        city: event.factory.city,
        address: event.factory.address,
      );

      result.fold(
        (failure) => emit(FactoriesError(failure.message)),
        (message) {
          emit(FactoryUpdated(message));
          add(FetchFactories()); 
        },
      );
    });


    
    on<DeleteFactoryEvent>((event, emit) async {
      emit(FactoriesLoading());

      final result = await deleteFactory(event.id);  

      result.fold(
        (failure) => emit(FactoriesError(failure.message)),
        (message) {
          emit(FactoryDeleted(message));
          add(FetchFactories()); 
        },
      );
    });


    
    on<SearchFactoriesEvent>((event, emit) async {
      emit(FactoriesLoading());

      final result = await searchFactories(event.query);

      result.fold(
        (failure) => emit(FactoriesError(failure.message)),
        (factories) => emit(FactoriesLoaded(factories)),
      );
    });
  }
  final GetAllFactoriesUsecase getAllFactories;
  final CreateFactoryUsecase createFactory;
  final UpdateFactoryUsecase updateFactory;
  final DeleteFactoryUsecase deleteFactory;
  final SearchFactoriesUsecase searchFactories;
}
