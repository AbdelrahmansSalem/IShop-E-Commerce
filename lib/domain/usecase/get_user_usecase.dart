import 'package:dartz/dartz.dart';
import 'package:ishop/data/network/Failure.dart';
import 'package:ishop/domain/models/models.dart';
import 'package:ishop/domain/repository/repository.dart';
import 'package:ishop/domain/usecase/base_usecase.dart';

class GetUserUsecase extends BaseUsecase<String, User?> {
  final Repository _repository;
  GetUserUsecase(this._repository);
  @override
  Future<Either<Failure, User?>> execute(String input) async {
    return await _repository.getUser(input);
  }
}
