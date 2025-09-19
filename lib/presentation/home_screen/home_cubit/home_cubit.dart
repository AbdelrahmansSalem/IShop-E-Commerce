import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ishop/domain/models/models.dart';
import 'package:ishop/domain/usecase/get_all_products_usecase.dart';
import 'package:ishop/presentation/home_screen/home_cubit/home_states.dart';

class HomeCubit extends Cubit<HomeStates> {
  HomeCubit(this._getAllProductsUsecase, this.currentUser)
      : super(HomeInitalState());
  static HomeCubit get(context) => BlocProvider.of(context);

  final GetAllProductsUsecase _getAllProductsUsecase;
  bool get_products_finish = false;

  List<Product> products = [];

  List<Product> cart_products = [];

  final User currentUser;
  Future<void> getProducts() async {
    get_products_finish = false;

    emit(GetProductsLoadingState());
    _getAllProductsUsecase.execute(null).then((value) {
      value.fold((l) {
        print(l.message);
        emit(GetProductsErrorState());
      }, (r) {
        get_products_finish = true;
        products = r;
        emit(GetProductsSuccessState());
      });
    });
    emit(GetProductsSuccessState());
  }

  void add_delete_Cart(Product product) {
    if (cart_products.contains(product)) {
      cart_products.removeWhere(
        (element) => element.id == product.id,
      );
    } else {
      cart_products.add(product);
    }
    emit(ChangeCartState());
  }

  void checkOut() {
    cart_products = [];

    emit(CheckOutState());
  }

  double get_products_price() {
    double price = 0;

    for (var element in cart_products) {
      price = price + element.price;
    }

    return price;
  }
}
