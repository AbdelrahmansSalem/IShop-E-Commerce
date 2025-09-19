import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ishop/data/requests/requests.dart';
import 'package:ishop/domain/models/models.dart';
import 'package:ishop/domain/usecase/add_user_usecase.dart';
import 'package:ishop/domain/usecase/check_email_exist_usecase.dart';
import 'package:ishop/presentation/register_screen/register_cubit/register_states.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit(this.addUserUsecase, this.checkEmailExistUsecase)
      : super(RegisterInitalState());

  final AddUserUsecase addUserUsecase;
  final CheckEmailExistUsecase checkEmailExistUsecase;
  static RegisterCubit get(context) => BlocProvider.of(context);
  TextEditingController typeController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController ConfirmPasswordController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  List<String> typeList = [
    UserType.Customer.getUserType(),
    UserType.Seller.getUserType()
  ];

  User createUserRequest() {
    return User(
        null,
        usernameController.text,
        emailController.text,
        passwordController.text,
        int.parse(phoneController.text),
        typeController.text,
        false);
  }

  Future<void> addUser() async {
    emit(AddUserLoadingState());
    await addUserUsecase.execute(createUserRequest()).then((value) {
      value.fold((l) {
        emit(AddUserErorrState());
        print(l.message);
      }, (r) {
        emit(AddUserSuccessState());
        print(r.id);
      });
    });
  }

  Future<bool> checkEmailExist() async {
    late bool isExist;
    emit(CheckEmailExistLoadingState());
    await checkEmailExistUsecase
        .execute(emailController.text.trim())
        .then((value) {
      value.fold(
        (l) {
          emit(CheckEmailExistErrorState());
          print(l.message);
        },
        (r) {
          emit(CheckEmailExistFinshingState());
          isExist = r['isExist']!;
        },
      );
    });
    return isExist;
  }
}
