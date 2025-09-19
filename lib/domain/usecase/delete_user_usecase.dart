import 'package:dartz/dartz.dart';
import 'package:ishop/data/network/Failure.dart';
import 'package:ishop/domain/repository/repository.dart';
import 'package:ishop/domain/usecase/base_usecase.dart';

class DeleteUserUsecase extends BaseUsecase<DeleteUserUsecaseInput, void> {
  final Repository _repository;
  DeleteUserUsecase(this._repository);

  @override
  Future<Either<Failure, void>> execute(DeleteUserUsecaseInput input) async {
    return await _repository.deleteUser(input.id, input.collectionPath);
  }
}

class DeleteUserUsecaseInput {
  String id;
  String collectionPath;
  DeleteUserUsecaseInput(this.id, this.collectionPath);
}
