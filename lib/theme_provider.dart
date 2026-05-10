import 'package:calculator2/app_color.dart';
import 'package:flutter/material.dart';

final lightTheme = ThemeData(
  useMaterial3: true,

  scaffoldBackgroundColor: AppColor.whiteColor,

  colorScheme: ColorScheme.light(primary: AppColor.blueColor, secondary: AppColor.greyWhiteColor),

  appBarTheme: AppBarTheme(
    backgroundColor: AppColor.whiteColor,
    foregroundColor: AppColor.blackColor,
    surfaceTintColor: Colors.transparent,
    elevation: 0,
  ),

  brightness: Brightness.light,
);

final darkTheme = ThemeData(
  useMaterial3: true,

  scaffoldBackgroundColor: AppColor.blackColor,

  colorScheme: ColorScheme.dark(primary: AppColor.yellowColor, secondary: AppColor.blackColor),

  appBarTheme: AppBarTheme(
    backgroundColor: AppColor.blackColor,
    foregroundColor: AppColor.whiteColor,
    surfaceTintColor: Colors.transparent,
    elevation: 0,
  ),

  brightness: Brightness.dark,
);

class ThemeProvider extends ChangeNotifier {
  ThemeData _currentTheme = lightTheme;

  ThemeData get currentTheme => _currentTheme;

  bool get isDarkMode => _currentTheme == darkTheme;

  ThemeMode get themeMode => isDarkMode ? ThemeMode.dark : ThemeMode.light;

  void toggleTheme() {
    _currentTheme = _currentTheme == lightTheme ? darkTheme : lightTheme;

    notifyListeners();
  }
}
