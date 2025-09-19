import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ishop/data/network/app_api.dart';
import 'package:ishop/data/requests/requests.dart';
import 'package:ishop/data/responses/responses.dart';

abstract class RemoteDataSource {
  Future<DocumentReference<Object?>> addUser(UserRequest user);
  Future<Map<String, bool>> checkEmailExist(String email);
  Future<UserResposne?> getUser(String email);
  Future<List<UserResposne>> getAllUser();
  Future<void> deleteUser(String id, String collectionPath);
  Future<void> pendingUserAccept(String id);
  Future<DocumentReference<Object?>> addProduct(ProductRequest product);
  Future<List<ProductResponse>> getSellerProducts(String sellerID);
  Future<void> deleteProduct(String productID);
  Future<List<ProductResponse>> getAllProducts();
}

class RemoteDataSourceImpl extends RemoteDataSource {
  final AppServiceClient _appServiceClient;
  RemoteDataSourceImpl(this._appServiceClient);

  @override
  Future<DocumentReference<Object?>> addUser(UserRequest user) async {
    return await _appServiceClient.addUser(user);
  }

  @override
  Future<Map<String, bool>> checkEmailExist(String email) async {
    return await _appServiceClient.checkEmailExist(email);
  }

  @override
  Future<UserResposne?> getUser(String email) async {
    return await _appServiceClient.getUser(email);
  }

  @override
  Future<List<UserResposne>> getAllUser() async {
    return await _appServiceClient.getAllUser();
  }

  @override
  Future<void> deleteUser(String id, String collectionPath) async {
    return await _appServiceClient.deleteUser(id, collectionPath);
  }

  @override
  Future<void> pendingUserAccept(String id) async {
    await _appServiceClient.pendingUserAccept(id);
  }

  @override
  Future<DocumentReference<Object?>> addProduct(ProductRequest product) async {
    return await _appServiceClient.addProduct(product);
  }

  @override
  Future<List<ProductResponse>> getSellerProducts(String sellerID) async {
    return await _appServiceClient.getSellerProducts(sellerID);
  }

  @override
  Future<void> deleteProduct(String id) async {
    return await _appServiceClient.deleteProduct(id);
  }

  @override
  Future<List<ProductResponse>> getAllProducts() async {
    return await _appServiceClient.getAllProducts();
  }
}
