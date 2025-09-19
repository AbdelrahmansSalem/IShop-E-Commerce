import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ishop/app/di.dart';
import 'package:ishop/domain/models/models.dart';
import 'package:ishop/domain/usecase/get_user_usecase.dart';
import 'package:ishop/presentation/admin_layout/admin_layout.dart';
import 'package:ishop/presentation/admin_messages/admin_messages_screen.dart';
import 'package:ishop/presentation/home_screen/home_screen.dart';
import 'package:ishop/presentation/login_screen/login_cubit/login_cubit.dart';
import 'package:ishop/presentation/login_screen/login_cubit/login_states.dart';
import 'package:ishop/presentation/register_screen/register_screen.dart';
import 'package:ishop/presentation/resources/color_manager.dart';
import 'package:ishop/presentation/resources/components.dart';
import 'package:ishop/presentation/resources/size_manager.dart';
import 'package:ishop/presentation/seller_layout/seller_layout.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  var scaffoldKey = GlobalKey<ScaffoldState>();
  var formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;

    return BlocProvider<LoginCubit>(
      create: (context) =>
          LoginCubit(instance<GetUserUsecase>(), instance<SharedPreferences>()),
      child: BlocConsumer<LoginCubit, LoginState>(
        builder: (context, state) {
          var _cubit = LoginCubit.get(context);
          return Scaffold(
            key: scaffoldKey,
            appBar: AppBar(
              centerTitle: true,
              title: Text("Login"),
            ),
            body: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.all(AppSize.s16),
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.max,
                    spacing: AppSize.s16,
                    children: [
                      Card(
                          clipBehavior: Clip.hardEdge,
                          child: SvgPicture.asset(
                            'assets/logo.svg',
                            height: height / 3,
                            width: double.infinity,
                          )),
                      defualtTextFormField(
                          type: TextInputType.emailAddress,
                          hintText: "Enter Your Email",
                          labelText: "Email",
                          obscureText: false,
                          prefix: Icons.email_outlined,
                          controller: _cubit.emailController,
                          context: context,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Email Must Not Be Empty";
                            }
                            return null;
                          }),
                      defualtTextFormField(
                          type: TextInputType.visiblePassword,
                          hintText: "Enter Your Password",
                          labelText: "Password",
                          obscureText: true,
                          prefix: Icons.lock_clock_outlined,
                          controller: _cubit.passwordController,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Password Must Not Be Empty";
                            }
                            return null;
                          },
                          context: context),
                      ElevatedButton(
                        onPressed: () async {
                          if (_cubit.checkAdmin()) {
                            Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                    builder: (context) => AdminLayout()));
                          } else {
                            if (formKey.currentState!.validate()) {
                              showDialog(
                                  context: context,
                                  builder: (context) => Center(
                                      child: CircularProgressIndicator()));
                              User? user = await _cubit.getUser();
                              Navigator.pop(context);
                              if (user != null) {
                                if (user.isPending!) {
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(SnackBar(
                                    content: Text(
                                        'Account is Pending Now, Wait for Admin Approval'),
                                  ));
                                } else {
                                  if (user.password ==
                                      _cubit.passwordController.text) {
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(SnackBar(
                                      content: Text('Welcome To Souq App'),
                                    ));
                                    if (await _cubit.saveLoggedUser()) {
                                      if (user.type ==
                                          UserType.Customer.getUserType()) {
                                        Navigator.of(context)
                                            .pushReplacement(MaterialPageRoute(
                                          builder: (context) => HomeScreen(
                                            currentUser: user,
                                          ),
                                        ));
                                      } else {
                                        Navigator.of(context)
                                            .pushReplacement(MaterialPageRoute(
                                          builder: (context) => SellerLayout(
                                            currentUser: user,
                                          ),
                                        ));
                                      }
                                    }
                                  } else {
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(SnackBar(
                                      content: Text('Password is Worng!'),
                                    ));
                                  }
                                }
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                        content: Text('Email is Not Found!')));
                              }
                            }
                          }
                        },
                        style: Theme.of(context).elevatedButtonTheme.style,
                        child: Text("Login"),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => RegisterScreen(),
                              ));
                        },
                        child: Text("Sign Up",
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge!
                                .copyWith(color: ColorManager.darkGrey)),
                      )
                    ],
                  ),
                ),
              ),
            ),
          );
        },
        listener: (context, state) {},
      ),
    );
  }
}
