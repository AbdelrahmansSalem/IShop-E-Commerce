import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ishop/domain/models/models.dart';
import 'package:ishop/domain/usecase/add_product_usecase.dart';
import 'package:ishop/domain/usecase/delete_product_usecase.dart';
import 'package:ishop/domain/usecase/get_seller_products_usecase.dart';
import 'package:ishop/presentation/seller_layout/seller_cubit/seller_state.dart';

class SellerCubit extends Cubit<SellerState> {
  SellerCubit(this._addProductUsecase, this._getSellerProductsUsecase,
      this._deleteProductUsecase, this.currentUser)
      : super(SellerInitialState());

  static SellerCubit get(context) => BlocProvider.of(context);

  var nameController = TextEditingController();
  var priceController = TextEditingController();

  final User? currentUser;

  bool get_products_finish = false;

  final AddProductUsecase _addProductUsecase;
  final DeleteProductUsecase _deleteProductUsecase;
  final GetSellerProductsUsecase _getSellerProductsUsecase;

  List products = [];

  Future<void> getProducts() async {
    get_products_finish = false;
    emit(GetProductsLoadingState());
    _getSellerProductsUsecase.execute(currentUser!.id!).then((value) {
      value.fold((l) {
        print(l.message);
        emit(GetProductsErrorState());
      }, (r) {
        products = r;
        get_products_finish = true;
        emit(GetProductsSuccessState());
      });
    });
    emit(GetProductsSuccessState());
  }

  Future<void> addProduct() async {
    emit(AddProductLoadingState());
    _addProductUsecase.execute(createProductRequest()).then((value) {
      value.fold((l) {
        print(l.message);
        emit(AddProductErrorState());
      }, (r) {
        getProducts();
        emit(AddProductSuccessState());
      });
    });
  }

  Product createProductRequest() {
    return Product(null, currentUser!.id!, nameController.text,
        double.parse(priceController.text));
  }

  void deleteProduct(String productID) {
    emit(DeleteProductLoadingState());
    _deleteProductUsecase.execute(productID).then((value) {
      value.fold((l) {
        print(l.message);
        emit(DeleteProductErrorState());
      }, (r) {
        getProducts();
        emit(DeleteProductSuccessState());
      });
    });
  }
}
