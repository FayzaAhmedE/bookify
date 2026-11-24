import 'package:bookify/core/constants/app_sizes.dart';
import 'package:bookify/core/constants/assets_data.dart';
import 'package:bookify/core/theme/app_colors.dart';
import 'package:bookify/core/theme/app_text_styles.dart';
import 'package:bookify/core/utils/extensions.dart';
import 'package:bookify/features/home/presentation/views/widgets/featured_cover_image.dart';
import 'package:material_ui/material_ui.dart';

class BookDetailsView extends StatelessWidget {
  const BookDetailsView({super.key});
  static const id = "BookDetailsView";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.close_rounded, color: AppColors.primaryLight),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.shopping_cart_outlined,
                color: AppColors.primaryLight,
              ),
            ),
          ),
        ],
      ),

      body: Column(
        children: [
          Center(
            child: SizedBox(
              height: context.screenHeight * 0.35,
              child: const AspectRatio(
                aspectRatio: 0.7,
                child: FeaturedCoverImage(),
              ),
            ),
          ),
          AppSizes.gapH30,
          Text('THINK AND GROW RICH', style: AppTextStyles.textStyle20.copyWith(fontFamily: AssetsData.kGTSectraFineFont,))
        ],
      ),
    );
  }
}
