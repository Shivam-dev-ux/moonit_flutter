import 'package:flutter/material.dart';
import 'package:moonit/app/theams/app_colors.dart';

/// DISPLAY (large hero text)
/// displayLarge     – 57   weight: regular   spacing: -0.25
/// displayMedium    – 45   weight: regular   spacing:  0.0
/// displaySmall     – 36   weight: regular   spacing:  0.0
///
/// HEADLINE (section titles)
/// headlineLarge    – 32   weight: regular   spacing:  0.0
/// headlineMedium   – 28   weight: regular   spacing:  0.0
/// headlineSmall    – 24   weight: regular   spacing:  0.0
///
/// TITLE (smaller section/subtitles)
/// titleLarge       – 22   weight: regular   spacing:  0.0
/// titleMedium      – 16   weight: medium    spacing:  0.15
/// titleSmall       – 14   weight: medium    spacing:  0.1
///
/// BODY (main content)
/// bodyLarge        – 16   weight: regular   spacing:  0.5
/// bodyMedium       – 14   weight: regular   spacing:  0.25
/// bodySmall        – 12   weight: regular   spacing:  0.4
///
/// LABEL (compact text, chips & buttons)
/// labelLarge       – 14   weight: medium    spacing:  0.1
/// labelMedium      – 12   weight: medium    spacing:  0.5
/// labelSmall       – 11   weight: medium    spacing:  0.5
///
/// Use these styles when defining TextTheme in Material 3.

final appTextTheme = TextTheme(
  titleMedium: TextStyle(
      fontFamily: "Cormorant Garamond",
      fontWeight: FontWeight.w400,
      color: textSecondaryColor),
  titleLarge: TextStyle(
      fontFamily: "Cormorant Garamond",
      fontWeight: FontWeight.w600,
      color: textSecondaryColor),
  labelSmall: TextStyle(
      fontFamily: "Cormorant Garamond",
      fontWeight: FontWeight.w600,
      color: appbarTextColor),
);
