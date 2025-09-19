import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ishop/app/di.dart';
import 'package:ishop/domain/models/models.dart';
import 'package:ishop/domain/usecase/add_user_usecase.dart';
import 'package:ishop/domain/usecase/check_email_exist_usecase.dart';
import 'package:ishop/presentation/login_screen/login_screen.dart';
import 'package:ishop/presentation/register_screen/register_cubit/register_cubit.dart';
import 'package:ishop/presentation/register_screen/register_cubit/register_states.dart';
import 'package:ishop/presentation/resources/color_manager.dart';
import 'package:ishop/presentation/resources/components.dart';
import 'package:ishop/presentation/resources/size_manager.dart';
import 'package:ishop/presentation/resources/string_manager.dart';
import 'package:list_picker/list_picker.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});
  final scaffoldKey = GlobalKey<ScaffoldState>();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider<RegisterCubit>(
      create: (context) => RegisterCubit(
          instance<AddUserUsecase>(), instance<CheckEmailExistUsecase>()),
      child: BlocConsumer<RegisterCubit, RegisterState>(
        builder: (context, state) {
          var _cubit = RegisterCubit.get(context);
          return Scaffold(
            key: scaffoldKey,
            appBar: AppBar(
              title: Text("Sign Up"),
            ),
            body: Center(
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Padding(
                  padding: EdgeInsets.all(AppSize.s8),
                  child: Form(
                    key: formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: AppSize.s16,
                      children: [
                        defualtTextFormField(
                            labelText: "Username",
                            context: context,
                            controller: _cubit.usernameController,
                            hintText: 'Enter Your Username',
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "Username Must Not Be Empty";
                              }

                              return null;
                            },
                            prefix: Icons.person),
                        defualtTextFormField(
                          labelText: "Email",
                          context: context,
                          controller: _cubit.emailController,
                          hintText: 'Enter Your Email',
                          prefix: Icons.email_outlined,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Email Must Not Be Empty";
                            }

                            return null;
                          },
                        ),
                        defualtTextFormField(
                          labelText: "Password",
                          context: context,
                          controller: _cubit.passwordController,
                          hintText: 'Password Your Password',
                          obscureText: true,
                          prefix: Icons.lock_clock_outlined,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Password Must Not Be Empty";
                            } else if (value.trim() !=
                                _cubit.ConfirmPasswordController.text.trim()) {
                              return "Passwords Don't Match";
                            }

                            return null;
                          },
                        ),
                        defualtTextFormField(
                          labelText: "Confirm Password",
                          context: context,
                          controller: _cubit.ConfirmPasswordController,
                          hintText: 'Confirm Your Password',
                          obscureText: true,
                          prefix: Icons.lock_clock_outlined,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Confirm Password Must Not Be Empty";
                            } else if (value.trim() !=
                                _cubit.passwordController.text.trim()) {
                              return "Passwords Don't Match";
                            }
                            return null;
                          },
                        ),
                        defualtTextFormField(
                            labelText: "Phone Number",
                            context: context,
                            controller: _cubit.phoneController,
                            type: TextInputType.number,
                            hintText: 'Enter Your Phone',
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "Phone Must Not Be Empty";
                              }
                              return null;
                            },
                            prefix: Icons.phone_iphone),
                        ElevatedButton(
                          onPressed: () async {
                            if (formKey.currentState!.validate()) {
                              showDialog(
                                context: context,
                                builder: (context) => Center(
                                  child: CircularProgressIndicator(),
                                ),
                              );
                              if (await _cubit.checkEmailExist()) {
                                Navigator.pop(context);
                                ScaffoldMessenger.of(context)
                                    .showSnackBar(SnackBar(
                                  content: Text('Email Already Exist'),
                                ));
                              } else {
                                _SelctUserTypeDialog(context, _cubit);
                              }
                            } else {}
                          },
                          style: Theme.of(context).elevatedButtonTheme.style,
                          child: Text("Sign Up"),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => LoginScreen(),
                                ));
                          },
                          child: Text("Login",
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
            ),
          );
        },
        listener: (context, state) {},
      ),
    );
  }

  Future<void> _SelctUserTypeDialog(BuildContext context, RegisterCubit cubit) {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'USER OPTION',
          ),
          titleTextStyle: Theme.of(context)
              .textTheme
              .titleLarge
              ?.copyWith(color: ColorManager.secondary),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'User Type !',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              ListPickerField(
                width: double.infinity,
                isRequired: true,
                label: 'Type',
                items: cubit.typeList,
                controller: cubit.typeController,
              )
            ],
          ),
          elevation: AppSize.s16,
          actionsAlignment: MainAxisAlignment.spaceBetween,
          actions: <Widget>[
            TextButton(
              child: Text(
                StringManager.continueText,
                style: Theme.of(context)
                    .textTheme
                    .bodyLarge
                    ?.copyWith(color: ColorManager.primary),
              ),
              onPressed: () async {
                if (cubit.typeController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Select Type Please !")));
                } else {
                  showDialog(
                    context: context,
                    builder: (context) => Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                  await cubit.addUser();
                  if (cubit.typeController.text ==
                      UserType.Seller.getUserType()) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text(
                          'Account is Pending Now , Wait for Admin Approval'),
                    ));
                  } else {
                    Navigator.pop(context, true);

                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text('Account Created Successfully'),
                    ));
                  }
                  Navigator.pop(context, true);

                  Navigator.pushReplacement(scaffoldKey.currentContext!,
                      MaterialPageRoute(builder: (context) => LoginScreen()));
                }
              },
            ),
            TextButton(
              child: Text(
                StringManager.cancel,
                style: Theme.of(context)
                    .textTheme
                    .bodyLarge
                    ?.copyWith(color: ColorManager.secondary),
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}
