import 'package:flutter/material.dart';

class AppSizes {
  AppSizes._();

  // Padding & Margins
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double sm2 = 12.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 64.0;

  // Border Radius
  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 20.0;
  static const double radiusFull = 999.0;

  // Component Heights
  static const double buttonHeight = 52.0;
  static const double inputHeight = 54.0;

  // Ready-to-use Gaps (instead of repeating SizedBox)
  static const SizedBox gapH4 = SizedBox(height: xs);
  static const SizedBox gapH8 = SizedBox(height: sm);
  static const SizedBox gapH16 = SizedBox(height: md);
  static const SizedBox gapH24 = SizedBox(height: lg);
  static const SizedBox gapH32 = SizedBox(height: xl);

  static const SizedBox gapW8 = SizedBox(width: sm);
  static const SizedBox gapW16 = SizedBox(width: md);
}