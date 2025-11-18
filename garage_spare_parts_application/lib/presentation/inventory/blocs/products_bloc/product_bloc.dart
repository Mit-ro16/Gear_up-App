import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/domain/usecase/products_usecases/add_product_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/products_usecases/delete_product_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/products_usecases/get_all_products_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/products_usecases/search_products_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/products_usecases/update_product_usecase.dart';

import 'product_event.dart';
import 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {

  ProductBloc(
    this.getAll,
    this.search,
    this.addProduct,
    this.update,
    this.delete,
  ) : super(ProductInitial()) {
    
    on<FetchProducts>((event, emit) async {
      emit(ProductLoading());
      final res = await getAll(event.factoryId);

      res.fold(
        (f) => emit(ProductError(f.message)),
        (list) => emit(ProductLoaded(list)),
      );
    });

    on<SearchProductsEvent>((event, emit) async {
      emit(ProductLoading());
      final res = await search(event.query, event.factoryId);

      res.fold(
        (f) => emit(ProductError(f.message)),
        (list) => emit(ProductLoaded(list)),
      );
    });


    on<AddProductEvent>((event, emit) async {
      emit(ProductLoading());
      final res = await addProduct(event.body);

      res.fold(
        (f) => emit(ProductError(f.message)),
        (msg) => emit(ProductAdded(msg)),
      );
    });

  
    on<UpdateProductEvent>((event, emit) async {
      emit(ProductLoading());
      final res = await update(event.id, event.body);

      res.fold(
        (f) => emit(ProductError(f.message)),
        (msg) => emit(ProductUpdated(msg)),
      );
    });

    on<DeleteProductEvent>((event, emit) async {
      emit(ProductLoading());
      final res = await delete(event.id);

      res.fold(
        (f) => emit(ProductError(f.message)),
        (msg) {
          emit(ProductDeleted(msg));

        
          add(FetchProducts(factoryId: event.factoryId));
        },
      );
    });
  }
  final GetAllProductsUsecase getAll;
  final SearchProductsUsecase search;
  final AddProductUsecase addProduct;
  final UpdateProductUsecase update;
  final DeleteProductUsecase delete;
}
