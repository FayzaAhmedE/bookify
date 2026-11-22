import 'package:bookify/core/constants/app_sizes.dart';
import 'package:bookify/core/constants/assets_data.dart';
import 'package:bookify/core/theme/app_colors.dart';
import 'package:bookify/core/utils/extensions.dart';
import 'package:flutter/material.dart';

class FeaturedItemWidget extends StatelessWidget {
  const FeaturedItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cardWidth = context.screenWidth * 0.35;

    return Align(
      alignment: Alignment.topCenter,
      child: SizedBox(
        width: cardWidth,
        child: AspectRatio(
          aspectRatio: 0.72,
          child: Stack(
            alignment: Alignment.bottomRight,
            children: [
              Positioned.fill(
                child: featuredCoverImage(context),
              ),
              Padding(
                padding: const EdgeInsets.all(AppSizes.sm),
                child: playActionButton(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Container featuredCoverImage(BuildContext context) {
    return Container(
                width: context.screenWidth * 0.3,
                height: context.screenHeight * 0.3,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                  image: DecorationImage(
                    image: AssetImage(AssetsData.testImage),
                    fit: BoxFit.fill,
                  ),
                ),
              );
  }

  Container playActionButton() {
    return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppSizes.radiusFull),
                  color: AppColors.primary.withValues(alpha: 0.4),
                ),
                child: IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.play_arrow),
                ),
              );
  }
}
