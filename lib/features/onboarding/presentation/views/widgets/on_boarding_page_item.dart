import 'package:bookify/core/constants/app_sizes.dart';
import 'package:bookify/core/theme/app_text_styles.dart';
import 'package:bookify/core/utils/extensions.dart';
import 'package:bookify/features/onboarding/presentation/models/on_boarding_model.dart';
import 'package:bookify/features/onboarding/presentation/views/widgets/on_boarding_img.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingPageItem extends StatelessWidget {
  const OnboardingPageItem({super.key, required this.model});

  final OnBoardingModel model;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // height: context.screenHeight * 0.3,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Center(child: OnBoardingImage(img: model.imgPath)),
          ),
          const SizedBox(height: 24),
          Text(
            model.title,
            style: AppTextStyles.title30,
            textAlign: TextAlign.center,
          ),
          AppSizes.gapH8,
          Text(
            model.subtitle,
            style: AppTextStyles.textStyle16.copyWith(
              color: Colors.white70,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
