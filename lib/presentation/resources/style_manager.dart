import 'package:flutter/material.dart';
import 'package:ishop/presentation/resources/color_manager.dart';
import 'package:ishop/presentation/resources/font_manager.dart';
import 'package:ishop/presentation/resources/size_manager.dart';

TextStyle _getTextStyle(double fontSize, FontWeight fontWeight, Color color) {
  return TextStyle(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      decoration: TextDecoration.none);
}

TextStyle AppBarTextStyle(
    {double fontSize = AppSize.s28, Color color = ColorManager.white}) {
  return _getTextStyle(fontSize, FontWeightManager.bold, color);
}

//medium style
TextStyle getheadlineLarge(
    {double fontSize = AppSize.s26, required Color color}) {
  return _getTextStyle(fontSize, FontWeightManager.bold, color);
}

//bold style
TextStyle getheadlineMedium(
    {double fontSize = AppSize.s20, required Color color}) {
  return _getTextStyle(fontSize, FontWeightManager.semiBold, color);
}

//semibold style
TextStyle getBodyLarge({double fontSize = AppSize.s20, required Color color}) {
  return _getTextStyle(fontSize, FontWeightManager.bold, color);
}

TextStyle getBodyMedium({double fontSize = AppSize.s18, required Color color}) {
  return _getTextStyle(fontSize, FontWeightManager.medium, color);
}

TextStyle getDisplayMedium(
    {double fontSize = AppSize.s14, required Color color}) {
  return _getTextStyle(fontSize, FontWeightManager.regular, color);
}

TextStyle getTitleLarge({double fontSize = AppSize.s20, required Color color}) {
  return _getTextStyle(fontSize, FontWeightManager.bold, color);
}
