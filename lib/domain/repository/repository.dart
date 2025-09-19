import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:ishop/data/network/Failure.dart';
import 'package:ishop/data/responses/responses.dart';
import 'package:ishop/domain/models/models.dart';

abstract class Repository {
  Future<Either<Failure, DocumentReference<Object?>>> addUser(User user);
  Future<Either<Failure, Map<String, bool>>> checkEmailExist(String email);
  Future<Either<Failure, User?>> getUser(String email);
  Future<Either<Failure, List<User>>> getAllUser();
  Future<Either<Failure, void>> deleteUser(String id, String collectionPath);
  Future<Either<Failure, void>> pendingUserAccept(String id);
  Future<Either<Failure, DocumentReference<Object?>>> addProduct(
      Product product);
  Future<Either<Failure, List<Product>>> getSellerProducts(String sellerID);
  Future<Either<Failure, void>> deleteProduct(String productID);
  Future<Either<Failure, List<Product>>> getAllProducts();
}
