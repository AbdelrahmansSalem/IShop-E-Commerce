import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ishop/domain/usecase/delete_user_usecase.dart';
import 'package:ishop/presentation/admin_layout/admin_cubit/admin_cubit.dart';
import 'package:ishop/presentation/admin_layout/admin_cubit/admin_states.dart';
import 'package:ishop/presentation/resources/color_manager.dart';
import 'package:ishop/presentation/resources/size_manager.dart';
import 'package:lottie/lottie.dart';
import 'package:toastification/toastification.dart';

class AdminHomeScreen extends StatelessWidget {
  const AdminHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    return BlocConsumer<AdminCubit, AdminStates>(
      builder: (context, state) {
        var _cubit = AdminCubit.get(context);

        return _ListBuilder(_cubit, height, width);
      },
      listener: (context, state) {},
    );
  }

  Widget _ListBuilder(AdminCubit cubit, height, width) {
    return ConditionalBuilder(
      condition: cubit.filtered_users.isEmpty && !cubit.get_users_finish,
      builder: (context) {
        return Center(
          child: CircularProgressIndicator(),
        );
      },
      fallback: (context) => ConditionalBuilder(
        condition: cubit.get_users_finish && cubit.filtered_users.isNotEmpty,
        builder: (context) {
          return RefreshIndicator(
            onRefresh: () async {
              cubit.getUsers();
            },
            child: ListView.separated(
                itemBuilder: (context, index) {
                  return _ItemListBuilder(cubit, height, width, index, context);
                },
                separatorBuilder: (context, index) => SizedBox(
                      height: AppSize.s8,
                    ),
                itemCount: cubit.filtered_users.length),
          );
        },
        fallback: (context) {
          return Center(
            child: Row(
              spacing: AppSize.s12,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.visibility_off_outlined,
                  size: AppSize.s40,
                ),
                Text(
                  "No Users Yet",
                  style: Theme.of(context)
                      .textTheme
                      .headlineLarge
                      ?.copyWith(color: ColorManager.secondary),
                )
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _ItemListBuilder(AdminCubit cubit, height, width, index, context) {
    return Padding(
      padding: const EdgeInsets.all(AppSize.s8),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSize.s8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            spacing: AppSize.s12,
            children: [
              Expanded(
                child: SizedBox(
                  height: height * 0.25,
                  width: width * 0.25,
                  child: Lottie.asset(
                    'assets/user animation.json',
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              SizedBox(
                width: AppSize.s16,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSize.s8,
                  children: [
                    Text(
                      cubit.filtered_users[index].username,
                      style: Theme.of(context).textTheme.headlineMedium,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                    Row(
                      spacing: AppSize.s12,
                      children: [
                        Text(cubit.filtered_users[index].type,
                            style: Theme.of(context).textTheme.bodyLarge),
                        Icon(
                          cubit.filtered_users[index].isPending!
                              ? Icons.pending
                              : Icons.verified,
                          color: cubit.users[index].isPending!
                              ? ColorManager.orange
                              : ColorManager.green,
                        )
                      ],
                    )
                  ],
                ),
              ),
              IconButton(
                icon: Icon(Icons.more_vert),
                onPressed: () {
                  cubit.scaffoldKey.currentState?.showBottomSheet(
                    (context) {
                      return Container(
                        width: width,
                        padding: const EdgeInsets.all(AppSize.s16),
                        decoration: BoxDecoration(
                          color: ColorManager.secondary,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(16),
                          ),
                        ),
                        child: Column(
                          spacing: AppSize.s12,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                'id: ${cubit.users[index].id}',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(color: ColorManager.white),
                              ),
                            ),
                            Text(
                              'Email: ${cubit.filtered_users[index].email}',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(color: ColorManager.white),
                            ),
                            Text(
                              'Phone: ${cubit.filtered_users[index].phone}',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(color: ColorManager.white),
                            ),
                            Text(
                              'User Type: ${cubit.filtered_users[index].password}',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(color: ColorManager.white),
                            ),
                            Text(
                              'Status: ${cubit.users[index].isPending! ? 'Pending' : 'Verified'}',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(color: ColorManager.white),
                            ),
                            ConditionalBuilder(
                              condition: cubit.filtered_users[index].isPending!,
                              builder: (context) => Row(
                                spacing: AppSize.s8,
                                mainAxisAlignment: MainAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Expanded(
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: ElevatedButton.icon(
                                        style: ButtonStyle(
                                            backgroundColor:
                                                WidgetStatePropertyAll(
                                                    ColorManager.error)),
                                        onPressed: () {
                                          var input = DeleteUserUsecaseInput(
                                              cubit.filtered_users[index].id!,
                                              "Pending Users");
                                          cubit.deleteUser(input);
                                          Navigator.pop(context);
                                        },
                                        label: Text(
                                          "Decline",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyLarge
                                              ?.copyWith(
                                                  color: ColorManager.white),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: ElevatedButton.icon(
                                        style: ButtonStyle(
                                            backgroundColor:
                                                WidgetStatePropertyAll(
                                                    ColorManager.green)),
                                        onPressed: () {
                                          cubit.changePendingUser(
                                              cubit.filtered_users[index].id!);
                                          Navigator.pop(context);
                                        },
                                        label: Text(
                                          "Confirm",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyLarge
                                              ?.copyWith(
                                                  color: ColorManager.white),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              fallback: (context) => Center(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: ElevatedButton.icon(
                                    onPressed: () async {
                                      Navigator.pop(context);
                                      var input = DeleteUserUsecaseInput(
                                          cubit.filtered_users[index].id!,
                                          "Users");
                                      showDialog(
                                        context: context,
                                        builder: (context) => Center(
                                          child: CircularProgressIndicator(),
                                        ),
                                      );
                                      await cubit.deleteUser(input);

                                      toastification.show(
                                        context:
                                            cubit.scaffoldKey.currentContext,
                                        title: Text('Hello, world!'),
                                        autoCloseDuration:
                                            const Duration(seconds: 5),
                                      );
                                    },
                                    label: Text(
                                      "Remove",
                                      style:
                                          Theme.of(context).textTheme.bodyLarge,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
