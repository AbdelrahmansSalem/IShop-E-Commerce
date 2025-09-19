import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:ishop/data/data_source/remote_data_source.dart';
import 'package:ishop/data/network/app_api.dart';
import 'package:ishop/data/network/network_info.dart';
import 'package:ishop/data/repository/repository_impl.dart';
import 'package:ishop/domain/repository/repository.dart';
import 'package:ishop/domain/usecase/add_product_usecase.dart';
import 'package:ishop/domain/usecase/add_user_usecase.dart';
import 'package:ishop/domain/usecase/check_email_exist_usecase.dart';
import 'package:ishop/domain/usecase/delete_product_usecase.dart';
import 'package:ishop/domain/usecase/delete_user_usecase.dart';
import 'package:ishop/domain/usecase/get_all_products_usecase.dart';
import 'package:ishop/domain/usecase/get_all_users_usecase.dart';
import 'package:ishop/domain/usecase/get_seller_products_usecase.dart';
import 'package:ishop/domain/usecase/get_user_usecase.dart';
import 'package:ishop/domain/usecase/pending_user_accept_usecase.dart';
import 'package:shared_preferences/shared_preferences.dart';

final instance = GetIt.instance;

Future<void> initAppModule() async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  instance.registerLazySingleton<SharedPreferences>(() => prefs);

  instance.registerLazySingleton<NetworkInfo>(
      () => NetworkInfoImpl(InternetConnectionChecker.instance));

  instance.registerLazySingleton<FirebaseFirestore>(
    () => FirebaseFirestore.instance,
  );

  instance.registerLazySingleton<AppServiceClient>(
    () => AppServiceClientImpl(instance()),
  );

  instance.registerLazySingleton<RemoteDataSource>(
    () => RemoteDataSourceImpl(instance()),
  );
  instance.registerLazySingleton<Repository>(
      () => RepositoryImpl(instance(), instance()));
}

initModules() {
  initAddUserModule();
  initCheckEmailExistModule();
  initGetUserModule();
  initGetAllUsersModule();
  initDeleteUserModule();
  initAcceptPendingUserModule();
  initAddProductModule();
  initGetSellerProductsModule();
  initDeleteProductModule();
  initGetProductsModule();
}

initAddUserModule() {
  if (!GetIt.I.isRegistered<AddUserUsecase>()) {
    instance.registerLazySingleton<AddUserUsecase>(
        () => AddUserUsecase(instance()));
  }
}

initCheckEmailExistModule() {
  if (!GetIt.I.isRegistered<CheckEmailExistUsecase>()) {
    instance.registerLazySingleton<CheckEmailExistUsecase>(
        () => CheckEmailExistUsecase(instance()));
  }
}

initGetUserModule() {
  if (!GetIt.I.isRegistered<GetUserUsecase>()) {
    instance.registerLazySingleton<GetUserUsecase>(
        () => GetUserUsecase(instance()));
  }
}

initGetAllUsersModule() {
  if (!GetIt.I.isRegistered<GetAllUsersUsecase>()) {
    instance.registerLazySingleton<GetAllUsersUsecase>(
        () => GetAllUsersUsecase(instance()));
  }
}

initDeleteUserModule() {
  if (!GetIt.I.isRegistered<DeleteUserUsecase>()) {
    instance.registerLazySingleton<DeleteUserUsecase>(
        () => DeleteUserUsecase(instance()));
  }
}

initAcceptPendingUserModule() {
  if (!GetIt.I.isRegistered<PendingUserAcceptUsecase>()) {
    instance.registerLazySingleton<PendingUserAcceptUsecase>(
        () => PendingUserAcceptUsecase(instance()));
  }
}

initAddProductModule() {
  if (!GetIt.I.isRegistered<AddProductUsecase>()) {
    instance.registerLazySingleton<AddProductUsecase>(
        () => AddProductUsecase(instance()));
  }
}

initGetSellerProductsModule() {
  if (!GetIt.I.isRegistered<GetSellerProductsUsecase>()) {
    instance.registerLazySingleton<GetSellerProductsUsecase>(
        () => GetSellerProductsUsecase(instance()));
  }
}

initDeleteProductModule() {
  if (!GetIt.I.isRegistered<DeleteProductUsecase>()) {
    instance.registerLazySingleton<DeleteProductUsecase>(
        () => DeleteProductUsecase(instance()));
  }
}

initGetProductsModule() {
  if (!GetIt.I.isRegistered<GetAllProductsUsecase>()) {
    instance.registerLazySingleton<GetAllProductsUsecase>(
        () => GetAllProductsUsecase(instance()));
  }
}
