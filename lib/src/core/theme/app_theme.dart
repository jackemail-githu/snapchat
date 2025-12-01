import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:snapchat/src/core/color/app_colors.dart';

class AppTheme {
  static ThemeData get light => ThemeData(
    colorScheme: ColorScheme.light(primary: AppColors.black),
    scaffoldBackgroundColor: AppColors.white,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(AppColors.blueAccent),
        textStyle: WidgetStatePropertyAll(
          GoogleFonts.poppins(
            color: AppColors.black
          )
        )
      ),
    ),
  );

  static ThemeData get dark => ThemeData(
    colorScheme: ColorScheme.dark(primary: AppColors.white),
    scaffoldBackgroundColor: AppColors.black,
  );
}
