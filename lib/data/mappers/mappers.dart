import 'package:ishop/app/extentions.dart';
import 'package:ishop/data/requests/requests.dart';
import 'package:ishop/data/responses/responses.dart';
import 'package:ishop/domain/models/models.dart';

extension UserResposneMapper on UserResposne {
  User toDomain() {
    return User(id, username.orEmpty(), email.orEmpty(), password.orEmpty(),
        phone.orZero(), type.orEmpty(), isPending.orFalse());
  }
}

extension UserMapper on User {
  UserRequest toRequest() {
    return UserRequest(username, email, password, phone, type);
  }
}

extension ProductResponseMapper on ProductResponse {
  Product toDomain() {
    return Product(id, sellerID.orEmpty(), name.orEmpty(), price.orZero());
  }
}

extension ProductMapper on Product {
  ProductRequest toRequest() {
    return ProductRequest(sellerID, name, price);
  }
}
