import 'package:dartz/dartz.dart';
import 'package:ishop/data/network/Failure.dart';
import 'package:ishop/domain/models/models.dart';
import 'package:ishop/domain/repository/repository.dart';
import 'package:ishop/domain/usecase/base_usecase.dart';

class GetAllProductsUsecase extends BaseUsecase<Null, List<Product>> {
  GetAllProductsUsecase(this._repository);
  final Repository _repository;
  @override
  Future<Either<Failure, List<Product>>> execute(input) async {
    return await _repository.getAllProducts();
  }
}
