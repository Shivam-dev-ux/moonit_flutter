import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:moonit/app/theams/app_colors.dart';

// https://medium.com/flutter-community/themes-in-flutter-part-1-75f52f2334ea
final ThemeData appThemeData = ThemeData(
  useMaterial3: false,
  primaryColor: primaryColor,
  primarySwatch: primarySwatchColor2,
  fontFamily: "Cormorant Garamond",
  scaffoldBackgroundColor: scaffoldBackgroundColor,
  textTheme: GoogleFonts.frauncesTextTheme(), // vidalokaTextTheme
  cardTheme: CardThemeData(
      color: whiteColor,
      surfaceTintColor: Colors.transparent
  ),
  tabBarTheme: TabBarThemeData(
      labelColor: whiteColor,
      unselectedLabelColor: whiteColor
  ),
  //buttonColor: primaryColor,
  disabledColor: disableColor,
);
