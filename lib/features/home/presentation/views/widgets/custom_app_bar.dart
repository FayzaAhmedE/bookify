import 'package:bookify/core/constants/app_sizes.dart';
import 'package:bookify/core/constants/assets_data.dart';
import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            vertical: AppSizes.lg,
          ),
          child: Image.asset(AssetsData.logoText, width: 120),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.search, size: AppSizes.xl),
        ), // Image.asset(
      ],
    );
  }
}
