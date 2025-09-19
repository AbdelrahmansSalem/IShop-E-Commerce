import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:ishop/app/di.dart';
import 'package:ishop/data/network/network_info.dart';
import 'package:ishop/domain/models/models.dart';
import 'package:ishop/domain/usecase/get_user_usecase.dart';
import 'package:ishop/presentation/home_screen/home_screen.dart';
import 'package:ishop/presentation/login_screen/login_screen.dart';
import 'package:ishop/presentation/resources/color_manager.dart';
import 'package:ishop/presentation/resources/size_manager.dart';
import 'package:ishop/presentation/seller_layout/seller_layout.dart';
import 'package:shared_preferences/shared_preferences.dart'; // Make sure this import path is correct

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  bool value = false;
  bool check_connect_done = false;

  @override
  void initState() {
    super.initState();
    checkInternet();
  }

  Future<void> checkInternet() async {
    setState(() {
      value = false;
      check_connect_done = false;
    });

    bool isConnected = await instance<NetworkInfo>().isConnected;
    setState(() {
      value = isConnected;
      check_connect_done = true;
    });

    // Navigate if connected
    if (isConnected) {
      Future.delayed(const Duration(milliseconds: 150), () async {
        if (mounted) {
          if (instance<SharedPreferences>().get('user') == null ||
              instance<SharedPreferences>().get('user') == '') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => LoginScreen()),
            );
          } else {
            var user;
            await instance<GetUserUsecase>()
                .execute(instance<SharedPreferences>().get('user') as String)
                .then((value) {
              value.fold((l) {
                print(l.message);
              }, (r) {
                user = r;
              });
            });
            if (user.type == UserType.Seller.getUserType()) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                    builder: (context) => SellerLayout(
                          currentUser: user,
                        )),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                    builder: (context) => HomeScreen(
                          currentUser: user,
                        )),
              );
            }
          }
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ConditionalBuilder(
        condition: value && check_connect_done,
        builder: (context) {
          return Center(
            child: Text(
              "Welcome To IShop App",
              style: Theme.of(context).textTheme.headlineLarge,
            ),
          );
        },
        fallback: (context) {
          return ConditionalBuilder(
            condition: !value && check_connect_done,
            builder: (context) {
              return Center(
                child: Column(
                  spacing: AppSize.s16,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.wifi_off,
                        size: AppSize.s60, color: ColorManager.grey),
                    Text(
                      "No Internet Connection",
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    ElevatedButton(
                      onPressed: checkInternet,
                      child: const Text("Retry"),
                    ),
                  ],
                ),
              );
            },
            fallback: (context) => const Center(
              child: CircularProgressIndicator(),
            ),
          );
        },
      ),
    );
  }
}
