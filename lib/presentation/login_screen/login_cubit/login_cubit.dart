import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ishop/domain/models/models.dart';
import 'package:ishop/domain/usecase/get_user_usecase.dart';
import 'package:ishop/presentation/login_screen/login_cubit/login_states.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._getUserUsecase, this.pref) : super(LoginInitalState());

  static LoginCubit get(context) => BlocProvider.of(context);
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final GetUserUsecase _getUserUsecase;
  final SharedPreferences pref;
  User? user;

  Future<User?> getUser() async {
    emit(LoginLoadingState());
    await _getUserUsecase.execute(emailController.text.trim()).then((value) {
      value.fold(
        (l) {
          print(l.message);
          emit(LoginErrorState());
        },
        (r) {
          emit(LoginSuccessState());

          user = r;
        },
      );
    });
    return user;
  }

  bool checkAdmin() {
    if (emailController.text.trim() == 'Admin' &&
        passwordController.text.trim() == 'Admin') {
      return true;
    }
    return false;
  }

  Future<bool> saveLoggedUser() async {
    return await pref.setString("user", emailController.text);
  }
}
