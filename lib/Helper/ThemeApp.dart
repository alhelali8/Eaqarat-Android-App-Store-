import 'package:flutter/material.dart';
import 'Constants.dart';

ThemeData ThemeApp() {
  return ThemeData(
    fontFamily: fontFamily,
    primarySwatch: Colors.blue,
    // scaffoldBackgroundColor: Colors.white,
    appBarTheme: AppBarTheme(
      titleTextStyle: TextStyle(
        color: Colors.black,
        fontSize: 18,
        fontFamily: fontFamily,
      ),
      iconTheme: IconThemeData(
        color: Colors.black,
      ),
      color: Colors.white,
      elevation: 0,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        onPrimary: Colors.white,
        primary: Colors.blue,
      ),
    ),
  );
}
