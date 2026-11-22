import 'package:bookify/core/constants/app_sizes.dart';
import 'package:bookify/core/constants/assets_data.dart';
import 'package:flutter/material.dart';

class FeaturedCoverImage extends StatelessWidget {
  const FeaturedCoverImage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                  image: DecorationImage(
                    image: AssetImage(AssetsData.testImage),
                    fit: BoxFit.cover,
                  ),
                ),
              );
  }
}