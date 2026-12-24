import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData herbalsTheme() => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.herbPrimary,
          primary: AppColors.herbPrimary,
          secondary: AppColors.herbAccent,
          surface: AppColors.herbSurface,
        ),
        scaffoldBackgroundColor: AppColors.herbBg,
        textTheme: GoogleFonts.latoTextTheme().copyWith(
          displayLarge: GoogleFonts.playfairDisplay(fontSize: 48, fontWeight: FontWeight.w700, color: AppColors.herbText),
          displayMedium: GoogleFonts.playfairDisplay(fontSize: 36, fontWeight: FontWeight.w600, color: AppColors.herbText),
          headlineMedium: GoogleFonts.playfairDisplay(fontSize: 24, fontWeight: FontWeight.w600, color: AppColors.herbText),
          bodyLarge: GoogleFonts.lato(fontSize: 16, color: AppColors.herbText),
          bodyMedium: GoogleFonts.lato(fontSize: 14, color: AppColors.herbTextLight),
        ),
        appBarTheme: const AppBarTheme(backgroundColor: AppColors.herbSurface, foregroundColor: AppColors.herbText, elevation: 0),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.herbPrimary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          ),
        ),
      );

  static ThemeData resinTheme() => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.resinPrimary,
          primary: AppColors.resinPrimary,
          secondary: AppColors.resinAccent,
          surface: AppColors.resinSurface,
        ),
        scaffoldBackgroundColor: AppColors.resinBg,
        textTheme: GoogleFonts.latoTextTheme().copyWith(
          displayLarge: GoogleFonts.playfairDisplay(fontSize: 48, fontWeight: FontWeight.w700, color: AppColors.resinText),
          displayMedium: GoogleFonts.playfairDisplay(fontSize: 36, fontWeight: FontWeight.w600, color: AppColors.resinText),
          headlineMedium: GoogleFonts.playfairDisplay(fontSize: 24, fontWeight: FontWeight.w600, color: AppColors.resinText),
          bodyLarge: GoogleFonts.lato(fontSize: 16, color: AppColors.resinText),
          bodyMedium: GoogleFonts.lato(fontSize: 14, color: AppColors.resinTextLight),
        ),
        appBarTheme: const AppBarTheme(backgroundColor: AppColors.resinSurface, foregroundColor: AppColors.resinText, elevation: 0),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.resinPrimary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          ),
        ),
      );

  // legacy
  static ThemeData customerTheme() => herbalsTheme();
  static ThemeData adminTheme() => resinTheme();
}
