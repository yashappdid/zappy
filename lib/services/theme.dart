import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

Color primaryColor = const Color(0xffFDD228);
Color secondaryColor = const Color(0xff2563EB);
Color backgroundDark = const Color(0xff231F20);
Color backgroundLight = const Color(0xffffffff);
const Color textPrimary = Color(0xff000000);
const Color textSecondary = Color(0xff737272);

class CustomTheme {
  static ThemeData light = ThemeData(
    fontFamily: "Poppins",
    brightness: Brightness.light,
    useMaterial3: true,
    scaffoldBackgroundColor: backgroundLight,
    hintColor: Colors.grey[700],
    canvasColor: secondaryColor,
    primaryColorLight: secondaryColor,
    splashColor: secondaryColor,
    shadowColor: Colors.grey[600],
    cardColor: Colors.grey[100],
    primaryColor: primaryColor,
    dividerColor: Colors.grey[600],
    primaryColorDark: Colors.black,
    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: primaryColor,
      onPrimary: Colors.white,
      secondary: secondaryColor,
      onSecondary: Colors.black,
      error: const Color(0xFFCF6679),
      onError: const Color(0xFFCF6679),
      surface: backgroundLight,
      onSurface: Colors.black,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: primaryColor,
      actionsIconTheme: IconThemeData(color: backgroundLight),
      iconTheme: IconThemeData(color: backgroundLight),
      systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: primaryColor,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.light),
    ),
    typography: Typography.material2021(),
    textTheme: TextTheme(
      labelLarge: GoogleFonts.sourceSans3(
        fontWeight: FontWeight.w500,
        color: textSecondary,
        fontSize: 14.0,
      ),
      labelMedium: GoogleFonts.sourceSans3(
        fontWeight: FontWeight.w400,
        color: textSecondary,
        fontSize: 12.0,
      ),
      labelSmall: GoogleFonts.sourceSans3(
        fontWeight: FontWeight.w400,
        color: textSecondary,
        fontSize: 11.0,
      ),
      headlineLarge: GoogleFonts.sourceSans3(
        fontWeight: FontWeight.w700,
        color: textSecondary,
        fontSize: 32.0,
      ),
      headlineMedium: GoogleFonts.sourceSans3(
        fontWeight: FontWeight.w600,
        color: textSecondary,
        fontSize: 28.0,
      ),
      headlineSmall: GoogleFonts.sourceSans3(
        fontWeight: FontWeight.w600,
        color: textSecondary,
        fontSize: 24.0,
      ),
      displayLarge: GoogleFonts.sourceSans3(
        fontWeight: FontWeight.w700,
        color: textSecondary,
        fontSize: 57.0,
      ),
      displayMedium: GoogleFonts.sourceSans3(
        fontWeight: FontWeight.w600,
        color: textSecondary,
        fontSize: 45.0,
      ),
      displaySmall: GoogleFonts.sourceSans3(
        fontWeight: FontWeight.w500,
        color: textSecondary,
        fontSize: 36.0,
      ),
      titleLarge: GoogleFonts.sourceSans3(
        fontWeight: FontWeight.w600,
        color: textSecondary,
        fontSize: 22.0,
      ),
      titleMedium: GoogleFonts.sourceSans3(
        fontWeight: FontWeight.w500,
        color: textSecondary,
        fontSize: 16.0,
      ),
      titleSmall: GoogleFonts.sourceSans3(
        fontWeight: FontWeight.w500,
        color: textSecondary,
        fontSize: 14.0,
      ),
      bodyLarge: GoogleFonts.sourceSans3(
        fontWeight: FontWeight.w400,
        color: textSecondary,
        fontSize: 16.0,
      ),
      bodyMedium: GoogleFonts.sourceSans3(
        fontWeight: FontWeight.w400,
        color: textSecondary,
        fontSize: 14.0,
      ),
      bodySmall: GoogleFonts.sourceSans3(
        fontWeight: FontWeight.w400,
        color: textSecondary,
        fontSize: 12.0,
      ),
    ),
  );
}
