import 'package:bookify/core/constants/app_sizes.dart';
import 'package:bookify/core/theme/app_text_styles.dart';
import 'package:bookify/core/utils/extensions.dart';
import 'package:bookify/features/home/data/models/book_model/book_model.dart';
import 'package:bookify/features/home/presentation/views/widgets/box_action.dart';
import 'package:bookify/features/home/presentation/views/widgets/featured_cover_image.dart';
import 'package:bookify/features/home/presentation/views/widgets/rating_item_widget.dart';
import 'package:material_ui/material_ui.dart';

class BooksDetailsSection extends StatelessWidget {
  const BooksDetailsSection({super.key, required this.bookModel});
  final BookModel bookModel;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: SizedBox(
            height: context.screenHeight * 0.40,
            child: const AspectRatio(
              aspectRatio: 0.7,
              child: FeaturedCoverImage(img: ""),
            ),
          ),
        ),
        AppSizes.gapH30,
        Text('THINK AND GROW RICH', style: AppTextStyles.title24),
        AppSizes.gapH8,
        Text(
          'NAPOLEON HILL',
          style: AppTextStyles.textStyle16.copyWith(
            fontStyle: FontStyle.italic,
            color: Colors.grey,
          ),
        ),
        AppSizes.gapH8,
        RatingItemWidget(ratingAvg: bookModel.ratingsAverage ?? 0.0,
                        ratingCount: bookModel.ratingsCount ?? 0,
                        ),
        AppSizes.gapH20,
        const BoxAction(),
      ],
    );
  }
}
