import 'package:flutter/material.dart';

ThemeData lightMode = ThemeData(
    fontFamily: 'Lexend Deca',
    colorScheme: ColorScheme.light(
      primary: Colors.red.shade200,
      secondary: Colors.red.shade900,
    ));

ThemeData darkMode = ThemeData(
    colorScheme: ColorScheme.dark(
  primary: Colors.grey.shade900,
  secondary: Colors.grey.shade200,
));
