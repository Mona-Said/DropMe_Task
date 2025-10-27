import 'package:dropme_task/shared/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';

ThemeData light = ThemeData(
    scaffoldBackgroundColor: HexColor('#F5F5F5'),
    appBarTheme: AppBarThemeData(
      elevation: 0.0,
      backgroundColor: HexColor('#F5F5F5'),
    ),
    progressIndicatorTheme:
        ProgressIndicatorThemeData(color: HexColor('#156651')),
    colorSchemeSeed: mainColor);
