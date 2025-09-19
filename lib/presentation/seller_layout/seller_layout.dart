import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ishop/app/di.dart';
import 'package:ishop/domain/models/models.dart';
import 'package:ishop/domain/usecase/add_product_usecase.dart';
import 'package:ishop/domain/usecase/delete_product_usecase.dart';
import 'package:ishop/domain/usecase/get_all_users_usecase.dart';
import 'package:ishop/domain/usecase/get_seller_products_usecase.dart';
import 'package:ishop/presentation/login_screen/login_screen.dart';
import 'package:ishop/presentation/resources/color_manager.dart';
import 'package:ishop/presentation/resources/components.dart';
import 'package:ishop/presentation/resources/size_manager.dart';
import 'package:ishop/presentation/seller_layout/seller_cubit/seller_cubit.dart';
import 'package:ishop/presentation/seller_layout/seller_cubit/seller_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SellerLayout extends StatelessWidget {
  SellerLayout({super.key, required this.currentUser});
  final User? currentUser;

  var scaffoldKey = GlobalKey<ScaffoldState>();
  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return BlocProvider<SellerCubit>(
        create: (context) => SellerCubit(
            instance<AddProductUsecase>(),
            instance<GetSellerProductsUsecase>(),
            instance<DeleteProductUsecase>(),
            currentUser)
          ..getProducts(),
        child: BlocConsumer<SellerCubit, SellerState>(
          builder: (context, state) {
            var _cubit = SellerCubit.get(context);
            return Scaffold(
              key: scaffoldKey,
              appBar: AppBar(
                elevation: AppSize.s0,
                backgroundColor: ColorManager.white,
                leading: Padding(
                  padding: const EdgeInsets.all(AppSize.s8),
                  child: Image.asset('assets/user_icon.png'),
                ),
                title: Text(
                  'ISHOP',
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.all(AppSize.s8),
                    child: IconButton(
                      icon: Icon(Icons.logout_outlined),
                      onPressed: () async {
                        await instance<SharedPreferences>()
                            .setString('user', '');
                        Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginScreen(),
                            ));
                      },
                    ),
                  ),
                ],
              ),
              body: buildProductsList(_cubit, size, state),
              floatingActionButton: FloatingActionButton.extended(
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(24)),
                    ),
                    builder: (context) {
                      return Padding(
                        padding: EdgeInsets.only(
                          bottom: MediaQuery.of(context).viewInsets.bottom,
                          left: AppSize.s16,
                          right: AppSize.s16,
                          top: AppSize.s24,
                        ),
                        child: Form(
                          key: formKey,
                          child: SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Center(
                                  child: Text("Add New Product",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge),
                                ),
                                SizedBox(height: AppSize.s16),
                                Divider(thickness: 1),
                                SizedBox(height: AppSize.s16),
                                defualtTextFormField(
                                  type: TextInputType.text,
                                  hintText: "Enter Product Name",
                                  labelText: "Product Name",
                                  prefix: Icons.shopping_bag_outlined,
                                  controller: _cubit.nameController,
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return "Product Name Must Not Be Empty";
                                    }
                                    return null;
                                  },
                                  context: context,
                                ),
                                SizedBox(height: AppSize.s12),
                                defualtTextFormField(
                                  type: TextInputType.number,
                                  hintText: "Enter Product Price",
                                  labelText: "Product Price",
                                  prefix: Icons.price_check_outlined,
                                  controller: _cubit.priceController,
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return "Product Price Must Not Be Empty";
                                    }
                                    return null;
                                  },
                                  context: context,
                                ),
                                SizedBox(height: AppSize.s24),
                                Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(AppSize.s8),
                                    child: ElevatedButton.icon(
                                      onPressed: () async {
                                        if (formKey.currentState!.validate()) {
                                          await _cubit.addProduct();
                                          Navigator.pop(
                                              context); // Close the sheet
                                        }
                                      },
                                      icon: Icon(Icons.shopping_bag_outlined),
                                      label: FittedBox(
                                          child: Text(
                                        "Add Product",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyLarge,
                                      )),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
                label: Text("Add Product"),
                icon: Icon(Icons.add),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            );
          },
          listener: (context, state) {},
        ));
  }

  Widget buildProductsList(SellerCubit cubit, Size size, SellerState state) =>
      ConditionalBuilder(
        condition: !cubit.get_products_finish && cubit.products.isEmpty,
        fallback: (context) => ConditionalBuilder(
          condition: cubit.products.isNotEmpty && cubit.get_products_finish,
          builder: (context) => ListView.separated(
            addAutomaticKeepAlives: true,
            physics: BouncingScrollPhysics(),
            itemBuilder: (context, index) =>
                buildProductItem(cubit, cubit.products[index], context, size),
            separatorBuilder: (context, index) => SizedBox(
              height: AppSize.s8,
            ),
            itemCount: cubit.products.length,
          ),
          fallback: (context) => Center(
              child: Text(
            'No Products Found',
            style: Theme.of(context)
                .textTheme
                .headlineLarge!
                .copyWith(color: ColorManager.grey),
          )),
        ),
        builder: (context) => Center(child: CircularProgressIndicator()),
      );

  Widget buildProductItem(cubit, Product product, context, Size size) =>
      Padding(
        padding: EdgeInsets.all(AppSize.s8),
        child: Card(
          child: Row(
            mainAxisSize: MainAxisSize.max,
            spacing: AppSize.s8,
            children: [
              Padding(
                padding: EdgeInsets.all(AppSize.s8),
                child: SizedBox(
                  width: size.width * 0.2,
                  height: size.height * 0.2,
                  child: SvgPicture.asset('assets/item.svg'),
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      maxLines: 1,
                      product.name,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    SizedBox(
                      height: AppSize.s8,
                    ),
                    Text(
                      '\$${product.price}',
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(color: ColorManager.primary),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {
                  cubit.deleteProduct(product.id!);
                },
                icon: Icon(
                  Icons.delete,
                  color: ColorManager.error,
                ),
              ),
            ],
          ),
        ),
      );
}
