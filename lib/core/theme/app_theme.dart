import 'package:air_cargo_front/src/utils/consts/app_colors.dart';
import 'package:flutter/material.dart';

abstract class AppThemeX {
  static ThemeData light = ThemeData(
    brightness: Brightness.light,
    disabledColor: AppColors.stroke,

    // ---------------------
    // Global Colors
    // ---------------------
    colorScheme: ColorScheme.light(
      primary: AppColors.bg1,
      secondary: AppColors.mainGreen,
      surface: AppColors.bg2,
    ),

    // scaffoldBackgroundColor: const Color(0xFFF5F6FA),

    // ---------------------
    // Global AppBar Theme
    // ---------------------
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.bg1,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.white1,
      ),
      iconTheme: IconThemeData(color: AppColors.white1, size: 24),
    ),

    // ---------------------
    // Global Drawer Theme
    // ---------------------
    // drawerTheme: const DrawerThemeData(
    //   backgroundColor: AppColour.backgroundLight,
    //   scrimColor: Colors.transparent, // optional
    //   elevation: 0,
    //   width: 260,
    // ),

    // ---------------------
    // Global Text Styles
    // ---------------------
    textTheme: TextTheme(
      titleLarge: const TextStyle(color: AppColors.white1),
      titleMedium: const TextStyle(color: AppColors.white1),
      titleSmall: const TextStyle(color: AppColors.white1),
      bodySmall: const TextStyle(color: AppColors.white2),
      bodyLarge: const TextStyle(color: AppColors.white1),
      bodyMedium: const TextStyle(color: AppColors.white2),
    ),

    // ---------------------
    // Global ListTile (Drawer Items)
    // ---------------------
    // listTileTheme: ListTileThemeData(
    //   selectedColor: Colors.white,
    //   selectedTileColor: const Color(0xFF4880FF).withValues(alpha: 0.15),
    //   iconColor: Colors.white.withValues(alpha: 0.8),
    //   textColor: Colors.white.withValues(alpha: 0.8),
    //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    //   minVerticalPadding: 14,
    // ),
  );

  // ---------------------
  // Dark Theme
  // ---------------------
  static ThemeData dark = ThemeData(
    brightness: Brightness.dark,
    disabledColor: AppColors.stroke,
    colorScheme: ColorScheme.dark(
      primary: AppColors.bg1,
      secondary: AppColors.mainGreen,
      surface: AppColors.bg2,
    ),
    scaffoldBackgroundColor: AppColors.mainGreen,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.bg1,
      elevation: 0,
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.white2,
      ),
      iconTheme: IconThemeData(color: AppColors.white1, size: 24),
    ),
    drawerTheme: const DrawerThemeData(
      scrimColor: Colors.transparent,
      backgroundColor: AppColors.mainGreen,
      width: 260,
      elevation: 0,
    ),
    buttonTheme: ButtonThemeData(
      buttonColor: AppColors.bg1,
      colorScheme: ColorScheme.dark(),
    ),
    textTheme: TextTheme(
      titleLarge: const TextStyle(color: AppColors.white1),
      titleMedium: const TextStyle(color: AppColors.white1),
      titleSmall: const TextStyle(color: AppColors.white1),
      bodySmall: const TextStyle(color: AppColors.white2),
      bodyLarge: const TextStyle(color: AppColors.white1),
      bodyMedium: const TextStyle(color: AppColors.white2),
    ),
    listTileTheme: ListTileThemeData(
      contentPadding: EdgeInsets.zero,
      horizontalTitleGap: 0, // Gap between leading icon and title
      minLeadingWidth: 0, // Minimum width for the leading widget
      minVerticalPadding: 0, // Vertical padding
    ),
  );
}
