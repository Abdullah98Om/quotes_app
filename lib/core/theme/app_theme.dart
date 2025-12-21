import 'package:flutter/material.dart';
import 'package:quotes_app/core/theme/app_color.dart';
import 'package:quotes_app/core/util/constant.dart';

class AppTheme {
  static ThemeData light = ThemeData(
    fontFamily: font1,
    brightness: Brightness.light,
    colorScheme: const ColorScheme.light(
      surface: AppColor.grayColor,
      primary: AppColor.primaryColor,
      secondary: AppColor.secondaryColor,
    ),
    scaffoldBackgroundColor: AppColor.backgroundColor,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 0,
      foregroundColor: AppColor.primaryColor,
      centerTitle: true,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColor.secondaryColor,
      foregroundColor: Colors.white,
      shape: CircleBorder(),
    ),
  );
}
