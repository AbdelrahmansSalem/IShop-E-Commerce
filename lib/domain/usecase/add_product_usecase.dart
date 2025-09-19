import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:ishop/data/network/Failure.dart';
import 'package:ishop/domain/models/models.dart';
import 'package:ishop/domain/repository/repository.dart';
import 'package:ishop/domain/usecase/base_usecase.dart';

class AddProductUsecase
    extends BaseUsecase<Product, DocumentReference<Object?>> {
  AddProductUsecase(this._repository);
  final Repository _repository;

  @override
  Future<Either<Failure, DocumentReference<Object?>>> execute(
      Product input) async {
    return await _repository.addProduct(input);
  }
}
