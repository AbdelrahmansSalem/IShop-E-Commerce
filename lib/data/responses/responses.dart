class UserResposne {
  String? id;
  String? username;
  String? email;
  String? password;
  int? phone;
  String? type;
  bool? isPending;

  UserResposne(this.username, this.email, this.password, this.phone, this.type,
      this.isPending);

  UserResposne.fromMap(Map<String, dynamic> map) {
    id = map['id'];
    username = map['username'];
    email = map['email'];
    password = map['password'];
    phone = map['phone'];
    type = map['type'];
    isPending = map['isPending'];
  }
}

class ProductResponse {
  String? id;
  String? sellerID;
  String? name;
  double? price;
  ProductResponse(this.id, this.sellerID, this.name, this.price);
  ProductResponse.fromMap(Map<String, dynamic> map) {
    id = map['id'];
    sellerID = map['sellerID'];
    name = map['name'];
    price = map['price'];
  }
}
