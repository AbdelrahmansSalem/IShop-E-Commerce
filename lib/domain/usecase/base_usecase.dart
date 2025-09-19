import 'package:dartz/dartz.dart';
import 'package:ishop/data/network/Failure.dart';

abstract class BaseUsecase<In, Out> {
  Future<Either<Failure, Out>> execute(In input);
}
