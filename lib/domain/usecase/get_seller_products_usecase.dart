import 'package:dartz/dartz.dart';
import 'package:ishop/data/network/Failure.dart';
import 'package:ishop/domain/models/models.dart';
import 'package:ishop/domain/repository/repository.dart';
import 'package:ishop/domain/usecase/base_usecase.dart';

class GetSellerProductsUsecase extends BaseUsecase<String, List<Product>> {
  final Repository repository;

  GetSellerProductsUsecase(this.repository);

  @override
  Future<Either<Failure, List<Product>>> execute(String input) async {
    return await repository.getSellerProducts(input);
  }
}
