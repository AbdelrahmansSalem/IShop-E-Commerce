import 'package:dartz/dartz.dart';
import 'package:ishop/data/network/Failure.dart';
import 'package:ishop/domain/repository/repository.dart';
import 'package:ishop/domain/usecase/base_usecase.dart';

class CheckEmailExistUsecase extends BaseUsecase<String, Map<String, bool>> {
  final Repository _repository;
  CheckEmailExistUsecase(this._repository);
  @override
  Future<Either<Failure, Map<String, bool>>> execute(String input) async {
    return await _repository.checkEmailExist(input);
  }
}
