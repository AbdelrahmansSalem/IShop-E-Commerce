enum UserType { Customer, Seller }

String CUSTOMER = 'Customer';
String SELLER = 'Seller';

extension UserTypeExtension on UserType {
  String getUserType() {
    switch (this) {
      case UserType.Customer:
        return CUSTOMER;
      case UserType.Seller:
        return SELLER;
    }
  }
}

class User {
  String? id;
  String username;
  String email;
  String password;
  int phone;
  String type;
  bool? isPending;
  User(this.id, this.username, this.email, this.password, this.phone, this.type,
      this.isPending);
}

class Product {
  String? id;
  String sellerID;
  String name;
  double price;
  Product(this.id,this.sellerID,this.name, this.price);
}
