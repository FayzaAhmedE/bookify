import 'package:bookify/core/constants/app_sizes.dart';
import 'package:bookify/core/router/app_routes.dart';
import 'package:bookify/core/theme/app_colors.dart';
import 'package:bookify/core/theme/app_text_styles.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class BoxAction extends StatelessWidget {
  const BoxAction({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 42),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Container(
              height: 50,
              decoration: const BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12),
                  bottomLeft: Radius.circular(12),
                ),
              ),
              child: Center(
                child: Text(
                  '19.99 €',
                  style: AppTextStyles.textStyle20.copyWith(
                    fontWeight: FontWeight.w900,
                    color: AppColors.primaryDark,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: Material(
              color: Colors.transparent,
              // borderRadius: BorderRadius.circular(AppSizes.radiusSm8),
              child: InkWell(
                borderRadius: BorderRadius.circular(AppSizes.radiusSm8),
                onTap: () {
                  GoRouter.of(context).push(AppRoutes.bookDetailsView);
                },
                child: Container(
                  height: 50,
                  decoration: const BoxDecoration(
                    color: Colors.deepOrangeAccent,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(12),
                      bottomRight: Radius.circular(12),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      'Free preview',
                      style: AppTextStyles.textStyle16.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryLight,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
