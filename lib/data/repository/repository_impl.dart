import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:ishop/data/data_source/remote_data_source.dart';
import 'package:ishop/data/mappers/mappers.dart';
import 'package:ishop/data/network/Failure.dart';
import 'package:ishop/data/network/error_handler.dart';
import 'package:ishop/data/network/network_info.dart';
import 'package:ishop/data/responses/responses.dart';
import 'package:ishop/domain/models/models.dart';
import 'package:ishop/domain/repository/repository.dart';

class RepositoryImpl extends Repository {
  final NetworkInfo _networkInfo;
  final RemoteDataSource _remoteDataSource;
  RepositoryImpl(this._networkInfo, this._remoteDataSource);
  @override
  Future<Either<Failure, DocumentReference<Object?>>> addUser(User user) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.addUser(user.toRequest());
        print("User added");
        print(response);
        return Right(response);
      } catch (error) {
        print(error.toString());
        return left(ErrorHandler.handle(error).failure);
      }
    } else {
      return left(DataSource.NO_INTERNET_CONNECTION.getFailure());
    }
  }

  @override
  Future<Either<Failure, Map<String, bool>>> checkEmailExist(
      String email) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.checkEmailExist(email);
        print(response);
        return Right(response);
      } catch (error) {
        print(error.toString());
        return left(ErrorHandler.handle(error).failure);
      }
    } else {
      return left(DataSource.NO_INTERNET_CONNECTION.getFailure());
    }
  }

  @override
  Future<Either<Failure, User?>> getUser(String email) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getUser(email);
        return right(response?.toDomain());
      } catch (error) {
        return left(ErrorHandler.handle(error).failure);
      }
    } else {
      return left(DataSource.NO_INTERNET_CONNECTION.getFailure());
    }
  }

  @override
  Future<Either<Failure, List<User>>> getAllUser() async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getAllUser();
        final users = response.map((user) => user.toDomain()).toList();
        return right(users);
      } catch (error) {
        return left(ErrorHandler.handle(error).failure);
      }
    } else {
      return left(DataSource.NO_INTERNET_CONNECTION.getFailure());
    }
  }

  @override
  Future<Either<Failure, void>> deleteUser(
      String id, String collectionPath) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.deleteUser(id, collectionPath);
        return Right(response);
      } catch (error) {
        return left(ErrorHandler.handle(error).failure);
      }
    } else {
      return left(DataSource.NO_INTERNET_CONNECTION.getFailure());
    }
  }

  @override
  Future<Either<Failure, void>> pendingUserAccept(String id) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.pendingUserAccept(id);
        return Right(response);
      } catch (error) {
        return left(ErrorHandler.handle(error).failure);
      }
    } else {
      return left(DataSource.NO_INTERNET_CONNECTION.getFailure());
    }
  }

  @override
  Future<Either<Failure, DocumentReference<Object?>>> addProduct(
      Product product) async {
    if (await _networkInfo.isConnected) {
      try {
        final response =
            await _remoteDataSource.addProduct(product.toRequest());
        print("Product added");
        print(response);
        return Right(response);
      } catch (error) {
        print(error.toString());
        return left(ErrorHandler.handle(error).failure);
      }
    } else {
      return left(DataSource.NO_INTERNET_CONNECTION.getFailure());
    }
  }

  @override
  Future<Either<Failure, List<Product>>> getSellerProducts(
      String sellerID) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getSellerProducts(sellerID);
        final products = response.map((product) => product.toDomain()).toList();
        return right(products);
      } catch (error) {
        return left(ErrorHandler.handle(error).failure);
      }
    } else {
      return left(DataSource.NO_INTERNET_CONNECTION.getFailure());
    }
  }

  @override
  Future<Either<Failure, void>> deleteProduct(String productID) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = _remoteDataSource.deleteProduct(productID);
        return Right(response);
      } catch (error) {
        return left(ErrorHandler.handle(error).failure);
      }
    } else {
      return left(DataSource.NO_INTERNET_CONNECTION.getFailure());
    }
  }

  @override
  Future<Either<Failure, List<Product>>> getAllProducts() async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getAllProducts();
        final products = response.map((product) => product.toDomain()).toList();
        return right(products);
      } catch (error) {
        return left(ErrorHandler.handle(error).failure);
      }
    } else {
      return left(DataSource.NO_INTERNET_CONNECTION.getFailure());
    }
  }
}
