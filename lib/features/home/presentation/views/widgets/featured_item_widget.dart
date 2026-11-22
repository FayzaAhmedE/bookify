import 'package:bookify/core/constants/app_sizes.dart';
import 'package:bookify/core/utils/extensions.dart';
import 'package:bookify/features/home/presentation/views/widgets/featured_cover_image.dart';
import 'package:bookify/features/home/presentation/views/widgets/play_action_button.dart';
import 'package:flutter/material.dart';

class FeaturedItemWidget extends StatelessWidget {
  const FeaturedItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: SizedBox(
        height: context.screenHeight * 0.35,
        child: const AspectRatio(
          aspectRatio: 0.7,
          child: Stack(
            alignment: Alignment.bottomRight,
            children: [
              Positioned.fill(child: FeaturedCoverImage()),
              Padding(
                padding: EdgeInsets.all(AppSizes.sm),
                child: PlayActionButton(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
