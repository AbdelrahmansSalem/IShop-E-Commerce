import 'package:dartz/dartz.dart';
import 'package:ishop/data/network/Failure.dart';
import 'package:ishop/domain/repository/repository.dart';
import 'package:ishop/domain/usecase/base_usecase.dart';

class DeleteProductUsecase extends BaseUsecase<String, void> {
  final Repository repository;

  DeleteProductUsecase(this.repository);

  @override
  Future<Either<Failure, void>> execute(String input) async {
    return await repository.deleteProduct(input);
  }
}
