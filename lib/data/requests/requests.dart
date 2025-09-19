import 'package:ishop/domain/models/models.dart';

class UserRequest {
  String? username;
  String? email;
  String? password;
  int? phone;
  String? type;

  UserRequest(this.username, this.email, this.password, this.phone, this.type);

  Map<String, dynamic> toRequest() {
    return {
      "username": username,
      'email': email,
      'password': password,
      'phoneNum': phone,
      'type': type,
    };
  }
}

class ProductRequest {
  String? sellerID;
  String? name;
  double? price;
  ProductRequest(this.sellerID, this.name, this.price);

  Map<String, dynamic> toRequest() {
    return {
      "sellerID": sellerID,
      'name': name,
      'price': price,
    };
  }
}
