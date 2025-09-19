import 'package:flutter/material.dart';
import 'package:ishop/presentation/home_screen/home_screen.dart';
import 'package:ishop/presentation/resources/theme_manager.dart';
import 'package:ishop/presentation/welcome_screen.dart';

class MainApp extends StatelessWidget {
  const MainApp._internal();
  static const MainApp _instance = MainApp._internal();
  factory MainApp() => _instance;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        theme: getApplicationTheme(),
        debugShowCheckedModeBanner: false,
        home: WelcomeScreen());
  }
}
