import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_sizes.dart';
import 'app_colors.dart';

abstract class AppTheme {

  static ThemeData get darkTheme {
    return ThemeData(
      textTheme: ThemeData.dark(useMaterial3: true).textTheme
          .apply(fontFamily: GoogleFonts.montserrat().fontFamily),
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: AppColors.primaryLight,
      scaffoldBackgroundColor: AppColors.primaryDark,

      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.primaryDark,
        foregroundColor: AppColors.textPrimaryDark,
        elevation: 0,
        centerTitle: true,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, AppSizes.buttonHeight52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusMd12),
          ),
        ),
      ),
     
    );
  }
}
