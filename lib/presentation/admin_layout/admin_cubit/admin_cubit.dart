import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ishop/domain/models/models.dart';
import 'package:ishop/domain/usecase/delete_user_usecase.dart';
import 'package:ishop/domain/usecase/get_all_users_usecase.dart';
import 'package:ishop/domain/usecase/pending_user_accept_usecase.dart';
import 'package:ishop/presentation/admin_home/admin_home_screen.dart';
import 'package:ishop/presentation/admin_layout/admin_cubit/admin_states.dart';
import 'package:ishop/presentation/admin_messages/admin_messages_screen.dart';

class AdminCubit extends Cubit<AdminStates> {
  AdminCubit(this._getAllUsersUsecase, this._deleteUserUsecase,
      this._pendingUserAcceptUsecase)
      : super(AdminInitalState());

  static AdminCubit get(context) => BlocProvider.of(context);

  final GetAllUsersUsecase _getAllUsersUsecase;
  final DeleteUserUsecase _deleteUserUsecase;
  final PendingUserAcceptUsecase _pendingUserAcceptUsecase;

  final List<Widget> screens = [AdminHomeScreen(), AdminMessagesScreen()];
  final List<BottomNavigationBarItem> list = [
    BottomNavigationBarItem(
        icon: Icon(Icons.account_box_outlined), label: "Users"),
    BottomNavigationBarItem(
        icon: Icon(Icons.message_outlined), label: "Messages"),
  ];
  int currentIndex = 0;
  var scaffoldKey = GlobalKey<ScaffoldState>();

  bool get_users_finish = false;

  List<String> filter_list = ['All Users', "Customers", 'Sellers', "Pending"];

  void changeBottomNavIndex({required int index}) {
    currentIndex = index;
    emit(ChangeBottomNavIndexState());
  }

  List<User> users = [];
  List<User> filtered_users = [];

  Future<void> getUsers() async {
    get_users_finish = false;
    users = [];
    filtered_users = [];
    emit(GetUsersLoadingState());
    _getAllUsersUsecase.execute(null).then((value) {
      value.fold((l) {
        emit(GetUsersErrorState());
        print(l.message);
      }, (r) {
        get_users_finish = true;
        users = r;
        filtered_users = r;
        emit(GetUsersSuccessState());
      });
    });
  }

  void changeFilterList(String? value) {
    if (value == filter_list[0]) {
      filtered_users = users;
    } else if (value == filter_list[1]) {
      filtered_users = users
          .where((user) => user.type == UserType.Customer.getUserType())
          .toList();
    } else if (value == filter_list[2]) {
      filtered_users = users
          .where((user) => user.type == UserType.Seller.getUserType())
          .toList();
    } else {
      filtered_users = users
          .where((user) => (user.type == UserType.Seller.getUserType() &&
              user.isPending == true))
          .toList();
    }
    emit(ChangeFilterListState());
  }

  Future<void> deleteUser(DeleteUserUsecaseInput input) async {
    emit(DeleteUserLoadingState());

    await _deleteUserUsecase.execute(input);
    users = users
        .where(
          (element) => element.id != input.id,
        )
        .toList();
    filtered_users = users;
    get_users_finish = true;

    emit(DeleteUserFinishingState());
  }

  Future<void> changePendingUser(String id) async {
    emit(ChangePendingUserLoadingState());
    await _pendingUserAcceptUsecase.execute(id);
    users = users.map((e) {
      if (e.id == id) {
        e.isPending = false;
      }
      return e;
    }).toList();
    filtered_users = users;

    get_users_finish = true;

    emit(ChangePendingUserFinishingState());
  }
}
