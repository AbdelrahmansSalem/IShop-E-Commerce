import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ishop/app/di.dart';
import 'package:ishop/domain/models/models.dart';
import 'package:ishop/domain/usecase/get_all_products_usecase.dart';
import 'package:ishop/presentation/home_screen/home_cubit/home_cubit.dart';
import 'package:ishop/presentation/home_screen/home_cubit/home_states.dart';
import 'package:ishop/presentation/login_screen/login_screen.dart';
import 'package:ishop/presentation/pofile_screen/porfile_screen.dart';
import 'package:ishop/presentation/resources/color_manager.dart';
import 'package:ishop/presentation/resources/size_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toastification/toastification.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.currentUser});
  final User currentUser;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<HomeCubit>(
      create: (context) =>
          HomeCubit(instance<GetAllProductsUsecase>(), currentUser)
            ..getProducts(),
      child: BlocConsumer<HomeCubit, HomeStates>(
        builder: (context, state) {
          var size = MediaQuery.of(context).size;
          var cubit = HomeCubit.get(context);
          return Scaffold(
              appBar: AppBar(
                elevation: AppSize.s0,
                backgroundColor: ColorManager.white,
                leading: Padding(
                  padding: const EdgeInsets.all(AppSize.s8),
                  child: IconButton(
                    icon: Image.asset(
                      'assets/user_icon.png',
                    ),
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PorfileScreen(),
                          ));
                    },
                  ),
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
              body: ItemsBuilder(size, cubit),
              bottomSheet: ConditionalBuilder(
                condition: cubit.cart_products.isNotEmpty,
                builder: (context) {
                  return Container(
                    decoration: BoxDecoration(
                      color: ColorManager.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 12,
                          offset: Offset(0, -2),
                        ),
                      ],
                      borderRadius: BorderRadius.vertical(
                          top: Radius.circular(AppSize.s24)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSize.s20,
                        vertical: AppSize.s16,
                      ),
                      child: Column(
                        spacing: AppSize.s8,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            spacing: AppSize.s16,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: ColorManager.primary
                                      .withValues(alpha: 0.1),
                                  shape: BoxShape.circle,
                                ),
                                padding: EdgeInsets.all(AppSize.s8),
                                child: Icon(
                                  Icons.shopping_bag_outlined,
                                  size: AppSize.s30,
                                  color: ColorManager.darkGrey,
                                ),
                              ),
                              Text(
                                "Cart",
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium!
                                    .copyWith(
                                      fontSize: AppSize.s26,
                                      color: ColorManager.darkGrey,
                                    ),
                              ),
                            ],
                          ),
                          Container(
                            constraints: BoxConstraints(maxHeight: 100),
                            child: ListView.separated(
                              shrinkWrap: true,
                              itemBuilder: (context, index) {
                                final product = cubit.cart_products[index];
                                return Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        product.name,
                                        style: Theme.of(context)
                                            .textTheme
                                            .headlineMedium
                                            ?.copyWith(
                                                color: ColorManager.darkGrey),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    Text(
                                      "\$${product.price.toStringAsFixed(2)}",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                            color: ColorManager.darkGrey,
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                  ],
                                );
                              },
                              separatorBuilder: (context, index) => Divider(
                                color: ColorManager.grey.withValues(alpha: 0.2),
                                height: AppSize.s8,
                              ),
                              itemCount: cubit.cart_products.length,
                            ),
                          ),
                          Divider(
                              thickness: 1.2,
                              color:
                                  ColorManager.primary.withValues(alpha: 0.2)),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: AppSize.s8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Total",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(color: ColorManager.darkGrey),
                                ),
                                Text(
                                  "\$${cubit.get_products_price().toStringAsFixed(2)}",
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineLarge
                                      ?.copyWith(
                                        color: ColorManager.darkGrey,
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: ColorManager.primary,
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(AppSize.s12),
                                ),
                                padding:
                                    EdgeInsets.symmetric(vertical: AppSize.s12),
                              ),
                              icon: Icon(Icons.payment,
                                  color: ColorManager.white),
                              label: FittedBox(
                                child: Text(
                                  "Checkout",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(
                                        color: ColorManager.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                              ),
                              onPressed: () {
                                cubit.checkOut();
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
                fallback: (context) {
                  return SizedBox();
                },
              ));
        },
        listener: (context, state) {},
      ),
    );
  }

  Widget ItemsBuilder(Size size, HomeCubit cubit) {
    return ConditionalBuilder(
      condition: !cubit.get_products_finish && cubit.products.isEmpty,
      builder: (context) => Center(
        child: CircularProgressIndicator(),
      ),
      fallback: (context) {
        return ConditionalBuilder(
          condition: cubit.get_products_finish && cubit.products.isNotEmpty,
          builder: (context) {
            return GridView.builder(
              itemCount: cubit.products.length,
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 200,
                mainAxisSpacing: AppSize.s8,
                crossAxisSpacing: AppSize.s8,
                childAspectRatio: 0.8,
              ),
              padding: const EdgeInsets.all(AppSize.s8),
              itemBuilder: (context, index) {
                final product = cubit.products[index];
                return GestureDetector(
                  onDoubleTap: () {
                    cubit.add_delete_Cart(product);
                  },
                  onTap: () {
                    toastification.show(
                      context: context,
                      title: Text('Double Press To Add To Cart!'),
                      animationDuration: const Duration(milliseconds: 400),
                      animationBuilder: (context, animation, alignment, child) {
                        return FadeTransition(
                          opacity: animation,
                          child: child,
                        );
                      },
                    );
                  },
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSize.s12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(AppSize.s12),
                      child: Column(
                        spacing: AppSize.s8,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(AppSize.s8),
                              child: SvgPicture.asset(
                                "assets/item.svg",
                                fit: BoxFit.contain,
                                height: size.height * 0.15,
                                width: size.width * 0.3,
                              ),
                            ),
                          ),
                          Text(
                            product.name,
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            "\$${product.price.toStringAsFixed(2)}",
                            textAlign: TextAlign.center,
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      color: ColorManager.primary,
                                      fontWeight: FontWeight.w600,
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
          fallback: (context) => Center(
              child: Text(
            'No Products Found',
            style: Theme.of(context)
                .textTheme
                .headlineLarge!
                .copyWith(color: ColorManager.grey),
          )),
        );
      },
    );
  }
}
