import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ishop/app/di.dart';
import 'package:ishop/domain/usecase/delete_user_usecase.dart';
import 'package:ishop/domain/usecase/get_all_users_usecase.dart';
import 'package:ishop/domain/usecase/pending_user_accept_usecase.dart';
import 'package:ishop/presentation/admin_layout/admin_cubit/admin_cubit.dart';
import 'package:ishop/presentation/admin_layout/admin_cubit/admin_states.dart';
import 'package:ishop/presentation/resources/color_manager.dart';
import 'package:ishop/presentation/resources/size_manager.dart';

class AdminLayout extends StatelessWidget {
  AdminLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AdminCubit>(
        create: (context) => AdminCubit(instance<GetAllUsersUsecase>(),
            instance<DeleteUserUsecase>(), instance<PendingUserAcceptUsecase>())
          ..getUsers(),
        child: BlocConsumer<AdminCubit, AdminStates>(
          builder: (context, state) {
            var _cubit = AdminCubit.get(context);
            return Scaffold(
              key: _cubit.scaffoldKey,
              appBar: AppBar(
                title: Text("Admin"),
                actions: [
                  DropdownButton(
                      iconSize: AppSize.s28,
                      padding: EdgeInsets.only(right: AppSize.s16),
                      icon: Icon(
                        Icons.filter_list_rounded,
                        color: ColorManager.secondary,
                      ),
                      elevation: 16,
                      isDense: true,
                      underline: Container(),
                      alignment: Alignment.center,
                      borderRadius: BorderRadius.circular(AppSize.s8),
                      items: _cubit.filter_list
                          .map(
                              (e) => DropdownMenuItem(value: e, child: Text(e)))
                          .toList(),
                      onChanged: (value) {
                        _cubit.changeFilterList(value);
                      })
                ],
              ),
              bottomNavigationBar: BottomNavigationBar(
                items: _cubit.list,
                currentIndex: _cubit.currentIndex,
                onTap: (value) {
                  _cubit.changeBottomNavIndex(index: value);
                },
              ),
              body: _cubit.screens[_cubit.currentIndex],
            );
          },
          listener: (context, state) {},
        ));
  }
}
