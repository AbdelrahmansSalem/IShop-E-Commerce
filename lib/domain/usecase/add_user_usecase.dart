import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:ishop/data/network/Failure.dart';
import 'package:ishop/domain/models/models.dart';
import 'package:ishop/domain/repository/repository.dart';
import 'package:ishop/domain/usecase/base_usecase.dart';

class AddUserUsecase extends BaseUsecase<User, DocumentReference<Object?>> {
  final Repository _repository;
  AddUserUsecase(this._repository);
  @override
  Future<Either<Failure, DocumentReference<Object?>>> execute(
      User input) async {
    return await _repository.addUser(input);
  }
}
