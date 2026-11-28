import 'package:bookify/core/constants/app_sizes.dart';
import 'package:bookify/core/theme/app_text_styles.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

class RatingItemWidget extends StatelessWidget {
  const RatingItemWidget({
    super.key,
    required this.ratingAvg,
    required this.ratingCount,
  });
  final int ratingCount;
  final double ratingAvg;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const FaIcon(
          FontAwesomeIcons.solidStar,
          color: Colors.yellow,
          size: 18,
        ),
        AppSizes.gapW6,
        Text(
          ratingAvg.toString(),
          style: AppTextStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        AppSizes.gapW6,
        Opacity(
          opacity: 0.7,
          child: Text(
            '($ratingCount)',
            style: AppTextStyles.textStyle16.copyWith(),
          ),
        ),
      ],
    );
  }
}
