import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz_unsafe.dart';
import 'package:ishop/data/requests/requests.dart';
import 'package:ishop/data/responses/responses.dart';
import 'package:ishop/domain/models/models.dart';

abstract class AppServiceClient {
  Future<DocumentReference<Object?>> addUser(UserRequest user);
  Future<Map<String, bool>> checkEmailExist(String email);
  Future<UserResposne?> getUser(String email);
  Future<List<UserResposne>> getAllUser();
  Future<void> deleteUser(String id, String collectionPath);
  Future<void> pendingUserAccept(String id);
  Future<DocumentReference<Object?>> addProduct(ProductRequest product);
  Future<List<ProductResponse>> getSellerProducts(String sellerID);
  Future<void> deleteProduct(String ProductID);
  Future<List<ProductResponse>> getAllProducts();
}

class AppServiceClientImpl extends AppServiceClient {
  final FirebaseFirestore _firestore;

  AppServiceClientImpl(this._firestore);

  @override
  Future<DocumentReference<Map<String, dynamic>>> addUser(
      UserRequest user) async {
    if (user.type == UserType.Customer.getUserType()) {
      return await _firestore.collection("Users").add(user.toRequest());
    } else {
      return await _firestore.collection("Pending Users").add(user.toRequest());
    }
  }

  @override
  Future<Map<String, bool>> checkEmailExist(String email) async {
    Map<String, bool> isExist = {'isExist': false, 'isPending': false};
    await _firestore
        .collection('Users')
        .where('email', isEqualTo: email)
        .get()
        .then((value) async {
      if (value.docs.isNotEmpty) {
        isExist['isExist'] = true;
        isExist['isPending'] = false;
      } else {
        await _firestore
            .collection('Pending Users')
            .where('email', isEqualTo: email)
            .get()
            .then((value) {
          if (value.docs.isNotEmpty) {
            isExist['isExist'] = true;
            isExist['isPending'] = true;
          }
        });
      }
    });
    return isExist;
  }

  @override
  Future<UserResposne?> getUser(String email) async {
    late UserResposne? userResposne;
    await _firestore
        .collection('Users')
        .where('email', isEqualTo: email)
        .get()
        .then((value) async {
      if (value.docs.isNotEmpty) {
        userResposne = UserResposne.fromMap(value.docs.first.data());
        userResposne?.id = value.docs.first.id;
        userResposne?.isPending = false;
      } else {
        await _firestore
            .collection('Pending Users')
            .where('email', isEqualTo: email)
            .get()
            .then((value) async {
          if (value.docs.isNotEmpty) {
            userResposne = UserResposne.fromMap(value.docs.first.data());
            userResposne?.id = value.docs.first.id;
            userResposne?.isPending = true;
          }
        });
      }
    });
    return userResposne;
  }

  @override
  Future<List<UserResposne>> getAllUser() async {
    List<UserResposne> users = [];
    final usersSnapshot = await _firestore.collection("Users").get();
    final pendingSnapshot = await _firestore.collection("Pending Users").get();
    for (var doc in usersSnapshot.docs) {
      users.add(
        UserResposne.fromMap(doc.data()),
      );
      users.last.id = doc.id;
      users.last.isPending = false;
    }
    for (var doc in pendingSnapshot.docs) {
      users.add(
        UserResposne.fromMap(doc.data()),
      );
      users.last.id = doc.id;
      users.last.isPending = true;
    }

    return users;
  }

  @override
  Future<void> deleteUser(String id, String collectionPath) async {
    await _firestore.collection(collectionPath).doc(id).delete().then((value) {
      print("User Deleted Successfully");
    }).catchError((error) {
      print(error.toString());
    });
  }

  @override
  Future<void> pendingUserAccept(String id) async {
    var user = await _firestore.collection("Pending Users").doc(id).get();
    if (user.data() != null) {
      await _firestore.collection("Users").add(user.data()!);
      await deleteUser(user.id, "Pending Users");
    }
  }

  @override
  Future<DocumentReference<Object?>> addProduct(ProductRequest product) async {
    return await _firestore.collection("Products").add(product.toRequest());
  }

  @override
  Future<List<ProductResponse>> getSellerProducts(String sellerID) async {
    List<ProductResponse> products = [];
    var data = await _firestore
        .collection("Products")
        .where('sellerID', isEqualTo: sellerID)
        .get();
    for (var doc in data.docs) {
      products.add(ProductResponse.fromMap(doc.data()));
      products.last.id = doc.id;
    }
    return products;
  }

  @override
  Future<void> deleteProduct(String productID) async {
    return _firestore
        .collection("Products")
        .doc(productID)
        .delete()
        .then((value) {
      print("Product Deleted Successfully");
    }).catchError((error) {
      print(error.toString());
    });
  }

  @override
  Future<List<ProductResponse>> getAllProducts() async {
    List<ProductResponse> list = [];
    await _firestore.collection('Products').get().then((value) {
      for (var data in value.docs) {
        list.add(ProductResponse.fromMap(data.data()));
        list.last.id = data.id;
      }
    });

    return list;
  }
}
