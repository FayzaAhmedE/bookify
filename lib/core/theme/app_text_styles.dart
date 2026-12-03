// ignore_for_file: deprecated_member_use

import 'package:bookify/core/constants/assets_data.dart';
import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

//
abstract class AppTextStyles {
  AppTextStyles._();
  static const TextStyle textStyle18 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimaryLight,
  );

  static const TextStyle textStyle20 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.normal,
    color: AppColors.textPrimaryLight,
  );

  static const TextStyle textStyle14 = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.textPrimaryLight,
  );

  static const TextStyle textStyle16 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimaryLight,
  );
  static const TextStyle title24 = TextStyle(
    fontSize: 24,
    fontFamily: AssetsData.kGTSectraFineFont,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimaryLight,
  );

  static const TextStyle title30 = TextStyle(
    fontSize: 30,
    fontFamily: AssetsData.kGTSectraFineFont,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimaryLight,
  );

  static TextStyle button = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w900,
    color: AppColors.primaryDark,
    fontFamily: AssetsData.kGTSectraFineFont,
  );
}
