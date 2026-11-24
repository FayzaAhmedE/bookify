// ignore: deprecated_member_use
import 'package:bookify/core/constants/app_sizes.dart';
import 'package:bookify/core/constants/assets_data.dart';
import 'package:bookify/core/router/app_routes.dart';
import 'package:bookify/core/theme/app_text_styles.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart'
    show FontAwesomeIcons, FaIcon;
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class BestSellerListViewItem extends StatelessWidget {
  const BestSellerListViewItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(0.3),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSizes.radiusSm8),
        onTap: () {
          GoRouter.of(context).push(AppRoutes.bookDetailsView);
        },
        child: SizedBox(
          height: 100,
          child: Row(
            children: [
              AspectRatio(
                aspectRatio: 2.7 / 4,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppSizes.radiusSm8),
                  child: Image.asset(AssetsData.testImage, fit: BoxFit.fill),
                ),
              ),
              AppSizes.gapW30,
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Harry Poter and the Goblet of Fire',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.textStyle20.copyWith(
                        fontFamily: AssetsData.kGTSectraFineFont,
                      ),
                    ),
                    AppSizes.gapH3,
                    const Text('J.K Rowling', style: AppTextStyles.textStyle14),
                    AppSizes.gapH3,
                    Row(
                      children: [
                        Text(
                          '19.99 €',
                          style: AppTextStyles.textStyle20.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),
                        const FaIcon(
                          FontAwesomeIcons.solidStar,
                          color: Colors.yellow,
                          size: 18,
                        ),
                        AppSizes.gapW6,
                        Text(
                          '4.8  ',
                          style: AppTextStyles.textStyle16.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        AppSizes.gapW6,
                        Text(
                          '(2390)',
                          style: AppTextStyles.textStyle16.copyWith(
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
