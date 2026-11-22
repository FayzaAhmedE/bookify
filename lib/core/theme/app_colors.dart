import 'package:flutter/material.dart';

class AppColors {
  AppColors._(); 
  
  // Primary & Secondary 
  static const Color primary = Colors.black;
  static const Color primaryDark = Colors.white;
  static const Color secondary = Color(0xFF03DAC6);

  // Backgrounds & Surfaces
  static const Color lightBackground = Color(0xFFF8F9FA);
  static const Color lightSurface = Colors.white;
  static const Color darkBackground = Color(0xff100B20);

  // Text Colors
  static const Color textPrimaryLight = Color(0xFF1A1A1A);
  static const Color textSecondaryLight = Color(0xFF6E6E73);
  static const Color textPrimaryDark = Color(0xFFF5F5F7);
  static const Color textSecondaryDark = Color(0xFFA1A1A6);

  // Status Colors
  static const Color success = Color(0xFF28A745);
  static const Color error = Color(0xFFDC3545);
  static const Color warning = Color(0xFFFFC107);
  static const Color info = Color(0xFF17A2B8);

  // Borders & Dividers
  static const Color borderLight = Color(0xFFE0E0E0);
  static const Color borderDark = Color(0xFF2C2C2E);
}