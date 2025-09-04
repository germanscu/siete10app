// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static String? primaryColorString = "#4162FF";
  static String? secondaryColorString = "#40BCFC";
  static String? whiteColorString = "#FFFFFF";
  static String? grayColorString = "#848AA4";
  static bool isLightTheme = true;

  static ThemeData getTheme() {
    if (isLightTheme) {
      return lightTheme();
    } else {
      return darkTheme();
    }
  }

  static TextTheme _buildTextTheme(TextTheme base) {
    return base.copyWith(
      titleLarge: GoogleFonts.poppins(
          textStyle: TextStyle(
              color: base.titleLarge!.color,
              fontSize: 20,
              fontWeight: FontWeight.w500)),
      titleMedium: GoogleFonts.poppins(
          textStyle: TextStyle(color: base.titleMedium!.color, fontSize: 18)),
      titleSmall: GoogleFonts.poppins(
          textStyle: TextStyle(
              color: base.titleSmall!.color,
              fontSize: 14,
              fontWeight: FontWeight.w500)),
      bodyMedium: GoogleFonts.poppins(
          textStyle: TextStyle(color: base.bodyMedium!.color, fontSize: 16)),
      bodyLarge: GoogleFonts.poppins(
          textStyle: TextStyle(color: base.bodyLarge!.color, fontSize: 14)),
      labelLarge: GoogleFonts.poppins(
          textStyle: TextStyle(
              color: base.labelLarge!.color,
              fontSize: 14,
              fontWeight: FontWeight.w500)),
      bodySmall: GoogleFonts.poppins(
          textStyle: TextStyle(color: base.bodySmall!.color, fontSize: 12)),
      headlineLarge: GoogleFonts.poppins(
          textStyle: TextStyle(color: base.headlineLarge!.color, fontSize: 34)),
      displaySmall: GoogleFonts.poppins(
          textStyle: TextStyle(color: base.displaySmall!.color, fontSize: 48)),
      displayMedium: GoogleFonts.poppins(
          textStyle: TextStyle(color: base.displayMedium!.color, fontSize: 60)),
      displayLarge: GoogleFonts.poppins(
          textStyle: TextStyle(color: base.displayLarge!.color, fontSize: 96)),
      headlineMedium: GoogleFonts.poppins(
          textStyle:
              TextStyle(color: base.headlineMedium!.color, fontSize: 24)),
      labelSmall: GoogleFonts.poppins(
          textStyle: TextStyle(color: base.labelSmall!.color, fontSize: 10)),
    );
  }

  static ThemeData lightTheme() {
    Color primaryColor = HexColor(primaryColorString!);
    Color secondaryColor = HexColor(secondaryColorString!);
    final ColorScheme colorScheme = const ColorScheme.light().copyWith(
      primary: primaryColor,
      secondary: secondaryColor,
    );

    final ThemeData base = ThemeData.light();
    return base.copyWith(
      appBarTheme: AppBarTheme(color: HexColor('#FBFCFF')),
      popupMenuTheme: PopupMenuThemeData(color: HexColor('#FBFCFF')),
      primaryColor: primaryColor,
      splashColor: Colors.white.withOpacity(0.1),
      hoverColor: Colors.transparent,
      splashFactory: InkRipple.splashFactory,
      highlightColor: Colors.transparent,
      canvasColor: Colors.white,
      scaffoldBackgroundColor: Colors.white,
      textTheme: _buildTextTheme(base.textTheme),
      primaryTextTheme: _buildTextTheme(base.textTheme),
      platform: TargetPlatform.iOS,
      indicatorColor: primaryColor,
      disabledColor: HexColor("#B7B7B7"),
      dividerColor: HexColor("#B7BAC2"), colorScheme: colorScheme.copyWith(background: Colors.white).copyWith(error: Colors.red),
    );
  }

  static ThemeData darkTheme() {
    Color primaryColor = HexColor(primaryColorString!);
    Color secondaryColor = HexColor(secondaryColorString!);
    final ColorScheme colorScheme = const ColorScheme.light().copyWith(
      primary: primaryColor,
      secondary: secondaryColor,
    );
    final ThemeData base = ThemeData.dark();
    return base.copyWith(
      popupMenuTheme: PopupMenuThemeData(color: HexColor('#1D1E25')),
      appBarTheme: AppBarTheme(color: HexColor('#1D1E25')),
      primaryColor: primaryColor,
      indicatorColor: Colors.white,
      splashColor: Colors.white24,
      splashFactory: InkRipple.splashFactory,
      canvasColor: Colors.white,
      scaffoldBackgroundColor: Colors.grey[850],
      buttonTheme: ButtonThemeData(
        colorScheme: colorScheme,
        textTheme: ButtonTextTheme.primary,
      ),
      textTheme: _buildTextTheme(base.textTheme),
      primaryTextTheme: _buildTextTheme(base.primaryTextTheme),
      platform: TargetPlatform.iOS,
      disabledColor: HexColor('#B7B7B7'),
      dividerColor: HexColor("#B7BAC2"), colorScheme: colorScheme.copyWith(background: Colors.grey[850]),
    );
  }
}

class HexColor extends Color {
  static int _getColorFromHex(String hexColor) {
    hexColor = hexColor.toUpperCase().replaceAll("#", "");
    if (hexColor.length == 6) {
      hexColor = "FF$hexColor";
    }
    return int.parse(hexColor, radix: 16);
  }

  HexColor(final String hexColor) : super(_getColorFromHex(hexColor));
}
