import 'package:dartz/dartz.dart';
import 'package:ishop/data/network/Failure.dart';
import 'package:ishop/domain/models/models.dart';
import 'package:ishop/domain/repository/repository.dart';
import 'package:ishop/domain/usecase/base_usecase.dart';

class GetAllUsersUsecase extends BaseUsecase<Null, List<User>> {
  final Repository _repository;
  GetAllUsersUsecase(this._repository);

  @override
  Future<Either<Failure, List<User>>> execute(Null) async {
    return await _repository.getAllUser();
  }
}
