import 'package:flutter/material.dart';
import 'package:move_app/core/appcolors.dart';

abstract class AppTheme {
  static ThemeData darkTheme = ThemeData(
    splashFactory: NoSplash.splashFactory,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Appcolor.miancolor,
      onSecondary: Appcolor.secondarycolor,
    ),
    scaffoldBackgroundColor: Appcolor.miancolor,
    appBarTheme: const AppBarTheme(
      backgroundColor: Appcolor.miancolor,
      centerTitle: true,
      iconTheme: IconThemeData(color: Appcolor.secondarycolor),
      actionsIconTheme: IconThemeData(color: Appcolor.secondarycolor),
      titleTextStyle: TextStyle(
        color: Appcolor.secondarycolor,
        fontWeight: FontWeight.w400,
        fontSize: 16,
      ),
    ),
  );
}
