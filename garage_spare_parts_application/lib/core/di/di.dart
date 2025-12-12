import 'package:garage_spare_parts_application/data/datasources/remote/order_remote_datasource.dart';
import 'package:garage_spare_parts_application/data/datasources/remote/product_remote_datasource.dart';
import 'package:garage_spare_parts_application/data/datasources/remote/profile_remote_datasource.dart';
import 'package:garage_spare_parts_application/data/datasources/remote/staff_remote_datasource.dart';
import 'package:garage_spare_parts_application/data/datasources/remote/upload_image_remote_datasource.dart';
import 'package:garage_spare_parts_application/data/repository_impl/order_repository_impl.dart';
import 'package:garage_spare_parts_application/data/repository_impl/product_repository_impl.dart';
import 'package:garage_spare_parts_application/data/repository_impl/profile_repository_impl.dart';
import 'package:garage_spare_parts_application/data/repository_impl/staff_repository_impl.dart';
import 'package:garage_spare_parts_application/domain/repository/order_repository.dart';
import 'package:garage_spare_parts_application/domain/repository/product_repository.dart';
import 'package:garage_spare_parts_application/domain/repository/profile_repository.dart';
import 'package:garage_spare_parts_application/domain/repository/staff_repository.dart';
import 'package:garage_spare_parts_application/domain/repository/user_reporitory.dart';
import 'package:garage_spare_parts_application/domain/usecase/order_usecases/get_all_orders_usecases.dart';
import 'package:garage_spare_parts_application/domain/usecase/products_usecases/add_product_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/profile_usecases/logout_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/staff_usecases/add_staff_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/staff_usecases/delete_staff_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/staff_usecases/update_staff_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/tools_usecases/add_tool_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/merchandise_usecases/delete_merchandise.dart';
import 'package:garage_spare_parts_application/domain/usecase/products_usecases/delete_product_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/tools_usecases/delete_tool_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/products_usecases/get_all_products_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/staff_usecases/get_all_staff_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/tools_usecases/get_all_tools_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/factory_usecases/search_factory_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/products_usecases/search_products_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/staff_usecases/search_staff_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/tools_usecases/search_tool_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/merchandise_usecases/update_merchandise_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/products_usecases/update_product_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/tools_usecases/update_tool_usecase.dart';
import 'package:garage_spare_parts_application/presentation/member/bloc/member_bloc.dart';
import 'package:garage_spare_parts_application/presentation/merchandise/bloc/merchandise_bloc.dart';
import 'package:garage_spare_parts_application/presentation/orders/bloc/order_bloc.dart';
import 'package:garage_spare_parts_application/presentation/inventory/blocs/products_bloc/product_bloc.dart';
import 'package:garage_spare_parts_application/presentation/staff/bloc/staff_bloc.dart';
import 'package:garage_spare_parts_application/presentation/tools/tools_bloc/tools_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:garage_spare_parts_application/core/network/dio_client.dart';

import 'package:garage_spare_parts_application/data/datasources/remote/auth_remote_datasource.dart';
import 'package:garage_spare_parts_application/data/repository_impl/auth_repository_impl.dart';
import 'package:garage_spare_parts_application/domain/repository/auth_repository.dart';
import 'package:garage_spare_parts_application/domain/usecase/auth_usecases/signin_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/auth_usecases/signup_usecase.dart';
import 'package:garage_spare_parts_application/presentation/auth/bloc/signin_bloc/signin_bloc.dart';
import 'package:garage_spare_parts_application/presentation/auth/bloc/signup_bloc/signup_bloc.dart';

import 'package:garage_spare_parts_application/data/datasources/remote/factory_remote_datasource.dart';
import 'package:garage_spare_parts_application/data/repository_impl/factory_repository_impl.dart';
import 'package:garage_spare_parts_application/domain/repository/factory_repository.dart';

import 'package:garage_spare_parts_application/domain/usecase/factory_usecases/get_all_factories_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/factory_usecases/create_factory_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/factory_usecases/update_factory_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/factory_usecases/delete_factory_usecase.dart';

import 'package:garage_spare_parts_application/presentation/factories/bloc/factories_bloc/factory_bloc.dart';

import 'package:garage_spare_parts_application/data/datasources/remote/tools_remote_datasource.dart';
import 'package:garage_spare_parts_application/data/repository_impl/tool_repository_impl.dart';
import 'package:garage_spare_parts_application/domain/repository/tool_repository.dart';

// ! Central Officer - Rewards
import 'package:garage_spare_parts_application/data/datasources/remote/member_remote_datasource.dart';
import 'package:garage_spare_parts_application/data/datasources/remote/merchandise_remote_datasource.dart';
import 'package:garage_spare_parts_application/data/repository_impl/member_repository_impl.dart';
import 'package:garage_spare_parts_application/data/repository_impl/merchandise_repository_impl.dart';
import 'package:garage_spare_parts_application/domain/repository/member_repository.dart';
import 'package:garage_spare_parts_application/domain/repository/merchandise_repository.dart';
import 'package:garage_spare_parts_application/domain/usecase/distributors_usecases/get_all_members_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/merchandise_usecases/get_all_merchandise_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/merchandise_usecases/add_merchandise_usecase.dart';
import 'package:garage_spare_parts_application/data/datasources/remote/user_remote_datasource.dart';
import 'package:garage_spare_parts_application/data/repository_impl/user_repository_impl.dart';
import 'package:garage_spare_parts_application/domain/usecase/profile_usecases/update_profile_usecase.dart'; // ✅ Added

GetIt di = GetIt.instance;

Future<void> initDependencies() async {
  di.registerLazySingleton(() => DioClient());

  // ! AUTH
  di.registerLazySingleton(() => AuthRemoteDataSource(di()));
  di.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(di()));
  di.registerLazySingleton(() => SigninUsecase(di()));
  di.registerLazySingleton(() => SignupUsecase(di()));
  di.registerFactory(() => SigninBloc(di()));
  di.registerFactory(() => SignupBloc(di()));

  // !FACTORY
  di.registerLazySingleton<FactoryRemoteDataSource>(
    () => FactoryRemoteDataSourceImpl(di()),
  );
  di.registerLazySingleton<FactoryRepository>(
    () => FactoryRepositoryImpl(di()),
  );
  di.registerLazySingleton(() => GetAllFactoriesUsecase(di()));
  di.registerLazySingleton(() => CreateFactoryUsecase(di()));
  di.registerLazySingleton(() => UpdateFactoryUsecase(di()));
  di.registerLazySingleton(() => DeleteFactoryUsecase(di()));
  di.registerLazySingleton(() => SearchFactoriesUsecase(di()));

  di.registerFactory(
    () => FactoryBloc(
      di<GetAllFactoriesUsecase>(),
      di<CreateFactoryUsecase>(),
      di<UpdateFactoryUsecase>(),
      di<DeleteFactoryUsecase>(),
      di<SearchFactoriesUsecase>(),
    ),
  );

  // !Tools
  di.registerLazySingleton<ToolRemoteDataSource>(
    () => ToolRemoteDataSourceImpl(di()),
  );
  di.registerLazySingleton<ToolRepository>(() => ToolRepositoryImpl(di()));
  di.registerLazySingleton(() => GetAllToolsUsecase(di()));
  di.registerLazySingleton(() => DeleteToolUsecase(di()));
  di.registerLazySingleton(() => UpdateToolUsecase(di()));
  di.registerLazySingleton(() => SearchToolUsecase(di()));
  di.registerLazySingleton(() => AddToolUsecase(di()));

  di.registerFactory(
    () => ToolsBloc(
      di<GetAllToolsUsecase>(),
      di<DeleteToolUsecase>(),
      di<UpdateToolUsecase>(),
      di<SearchToolUsecase>(),
      di<AddToolUsecase>(),
    ),
  );

  // !products
  di.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductRemoteDataSourceImpl(di()),
  );
  di.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(di()),
  );
  di.registerLazySingleton(() => GetAllProductsUsecase(di()));
  di.registerLazySingleton(() => SearchProductsUsecase(di()));
  di.registerLazySingleton(() => AddProductUsecase(di()));
  di.registerLazySingleton(() => UpdateProductUsecase(di()));
  di.registerLazySingleton(() => DeleteProductUsecase(di()));

  di.registerFactory(
    () => ProductBloc(
      di<GetAllProductsUsecase>(),
      di<SearchProductsUsecase>(),
      di<AddProductUsecase>(),
      di<UpdateProductUsecase>(),
      di<DeleteProductUsecase>(),
    ),
  );

  //! Staff

  di.registerLazySingleton<StaffRemoteDataSourceImpl>(
    () => StaffRemoteDataSourceImpl(di()),
  );

  di.registerLazySingleton<StaffRepository>(
    () => StaffRepositoryImpl(di<StaffRemoteDataSourceImpl>()),
  );

  di.registerLazySingleton(() => GetAllStaffUsecase(di()));
  di.registerLazySingleton(() => SearchStaffUsecase(di()));
  di.registerLazySingleton(() => AddStaffUsecase(di()));
  di.registerLazySingleton(() => UpdateStaffUsecase(di()));
  di.registerLazySingleton(() => DeleteStaffUsecase(di()));

  di.registerFactory(
    () => StaffBloc(
      di<GetAllStaffUsecase>(),
      di<SearchStaffUsecase>(),
      di<UpdateStaffUsecase>(),
      di<DeleteStaffUsecase>(),
    ),
  );

  di.registerLazySingleton<MemberRemoteDataSource>(
    () => MemberRemoteDataSource(di()),
  );
  di.registerLazySingleton<MemberRepository>(() => MemberRepositoryImpl(di()));
  di.registerLazySingleton(() => GetAllMembersUsecase(di()));
  di.registerFactory(() => MemberBloc(di()));

  di.registerLazySingleton<MerchandiseRemoteDataSource>(
    () => MerchandiseRemoteDataSource(di()),
  );
  di.registerLazySingleton<MerchandiseRepository>(
    () => MerchandiseRepositoryImpl(di()),
  );
  di.registerLazySingleton(() => GetAllMerchandiseUsecase(di()));
  di.registerLazySingleton(() => AddMerchandiseUsecase(di()));
  di.registerLazySingleton(() => UpdateMerchandiseUsecase(di()));
  di.registerLazySingleton(() => DeleteMerchandiseUsecase(di()));

  di.registerFactory(
    () => MerchandiseBloc(
      di<GetAllMerchandiseUsecase>(),
      di<AddMerchandiseUsecase>(),
      di<UpdateMerchandiseUsecase>(),
      di<DeleteMerchandiseUsecase>(),
    ),
  );

  di.registerLazySingleton<UserRemoteDataSource>(
    () => UserRemoteDataSource(di()),
  );
  di.registerLazySingleton<UserRepository>(() => UserRepositoryImpl(di()));
  di.registerLazySingleton(() => UpdateProfileUsecase(di()));

  di.registerLazySingleton<OrderRemoteDataSource>(
    () => OrderRemoteDataSourceImpl(di()),
  );
  di.registerLazySingleton<OrderRepository>(() => OrderRepositoryImpl(di()));
  di.registerLazySingleton(() => GetAllOrdersUsecase(di()));
  di.registerFactory(() => OrderBloc(di<GetAllOrdersUsecase>()));

  di.registerLazySingleton(() => UploadImageRemoteDatasource(di()));
  di.registerLazySingleton(() => ProfileRemoteDatasource(di()));
  di.registerLazySingleton(() => LogoutUsecase(di()));

  di.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(di(), di()),
  );
}
