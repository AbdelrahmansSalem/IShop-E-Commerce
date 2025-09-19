import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ishop/presentation/resources/color_manager.dart';
import 'package:ishop/presentation/resources/size_manager.dart';
import 'package:ishop/presentation/resources/style_manager.dart';

ThemeData getApplicationTheme() {
  return ThemeData(
      scaffoldBackgroundColor: ColorManager.white,
      primaryColor: ColorManager.primary,
      primaryColorLight: ColorManager.primary,
      primaryColorDark: ColorManager.primary,
      disabledColor: ColorManager.grey,
      splashColor: ColorManager.lightGrey,
      //
      cardTheme: CardTheme(
          color: ColorManager.white,
          elevation: AppSize.s8,
          shadowColor: ColorManager.lightGrey),
      //
      appBarTheme: AppBarTheme(
          systemOverlayStyle: SystemUiOverlayStyle(
            statusBarColor: ColorManager.white,
            statusBarIconBrightness: Brightness.dark,
          ),
          color: ColorManager.primary,
          shadowColor: ColorManager.lightGrey,
          centerTitle: true,
          titleTextStyle: AppBarTextStyle(),
          elevation: AppSize.s4),
      //
      textTheme: TextTheme(
          titleLarge: getTitleLarge(color: ColorManager.primary),
          headlineLarge: getheadlineLarge(color: ColorManager.primary),
          headlineMedium: getheadlineMedium(color: ColorManager.darkGrey),
          bodyLarge: getBodyLarge(color: ColorManager.secondary),
          bodyMedium: getBodyMedium(color: ColorManager.primary),
          displayMedium: getDisplayMedium(color: ColorManager.grey)),

      //
      inputDecorationTheme: InputDecorationTheme(
          // prefixIconColor: ColorManager.lightGrey,
          prefixIconColor: ColorManager.primary,

          // contentPadding: const EdgeInsets.all(AppPadding.p8),
          hintStyle: getBodyMedium(color: ColorManager.grey),
          labelStyle: getBodyMedium(color: ColorManager.primary),
          errorStyle: getDisplayMedium(color: ColorManager.error),
          helperStyle: getBodyMedium(color: ColorManager.black),
          enabledBorder: OutlineInputBorder(
              borderSide:
                  BorderSide(color: ColorManager.grey, width: AppSize.s1),
              borderRadius: BorderRadius.circular(AppSize.s8)),
          focusedBorder: OutlineInputBorder(
              borderSide:
                  BorderSide(color: ColorManager.primary, width: AppSize.s1),
              borderRadius: BorderRadius.circular(AppSize.s8)),
          errorBorder: OutlineInputBorder(
              borderSide:
                  BorderSide(color: ColorManager.error, width: AppSize.s1),
              borderRadius: BorderRadius.circular(AppSize.s8)),
          focusedErrorBorder: OutlineInputBorder(
              borderSide:
                  BorderSide(color: ColorManager.primary, width: AppSize.s1),
              borderRadius: BorderRadius.circular(AppSize.s8))),
      //
      elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
              elevation: AppSize.s8,
              fixedSize: Size(double.infinity, AppSize.s16),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSize.s8)),
              backgroundColor: ColorManager.white,
              foregroundColor: ColorManager.primary, // <-- Important!

              textStyle: getBodyLarge(color: ColorManager.primary))),

      //
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: ColorManager.white,
          landscapeLayout: BottomNavigationBarLandscapeLayout.centered,
          type: BottomNavigationBarType.shifting,
          selectedLabelStyle: getBodyLarge(color: ColorManager.secondary),
          elevation: AppSize.s12,
          unselectedItemColor: ColorManager.grey,
          selectedItemColor: ColorManager.secondary),
      snackBarTheme: SnackBarThemeData(
          backgroundColor: ColorManager.white,
          showCloseIcon: true,
          elevation: AppSize.s16,
          contentTextStyle: getBodyLarge(color: ColorManager.darkGrey)),
      dialogTheme: DialogTheme(
          backgroundColor: ColorManager.white,
          elevation: AppSize.s16,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppSize.s8))),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: ColorManager.white,
        refreshBackgroundColor: ColorManager.lightGrey,
        circularTrackColor: ColorManager.secondary,
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: ColorManager.secondary,
          foregroundColor: ColorManager.white,
          focusColor: ColorManager.orange,
          hoverColor: ColorManager.gold,
          shape: OutlineInputBorder(),
          iconSize: AppSize.s28,
          elevation: AppSize.s8));
}
