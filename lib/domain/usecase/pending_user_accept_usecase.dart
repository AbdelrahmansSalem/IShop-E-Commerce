import 'package:dartz/dartz.dart';
import 'package:ishop/data/network/Failure.dart';
import 'package:ishop/domain/repository/repository.dart';
import 'package:ishop/domain/usecase/base_usecase.dart';

class PendingUserAcceptUsecase extends BaseUsecase<String, void> {
  Repository _repository;
  PendingUserAcceptUsecase(this._repository);
  @override
  Future<Either<Failure, void>> execute(String input) async {
    return await _repository.pendingUserAccept(input);
  }
}
