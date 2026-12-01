// ignore: deprecated_member_use
import 'package:bookify/core/constants/app_sizes.dart';
import 'package:bookify/core/constants/assets_data.dart';
import 'package:bookify/core/router/app_routes.dart';
import 'package:bookify/core/theme/app_text_styles.dart';
import 'package:bookify/features/home/data/models/book_model/book_model.dart';
import 'package:bookify/features/home/presentation/views/widgets/featured_cover_image.dart';
import 'package:bookify/features/home/presentation/views/widgets/rating_item_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class BookListViewItem extends StatelessWidget {
  const BookListViewItem({super.key, required this.bookModel});
  final BookModel bookModel;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(AppSizes.radiusSm8),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSizes.radiusSm8),
        onTap: () {
          GoRouter.of(context)
              .push(AppRoutes.bookDetailsView, extra: bookModel);
        },
        child: SizedBox(
          height: 125,
          child: Row(
            children: [
              AspectRatio(
                aspectRatio: 2.7 / 4,
                child: bookModel.coverI == null
                    ? Image.asset(
                        'assets/images/placeholder_book.png',
                        fit: BoxFit.contain,
                      )
                    : FeaturedCoverImage(
                        img:
                            'https://covers.openlibrary.org/b/id/${bookModel.coverI}-L.jpg',
                      ),
              ),
              AppSizes.gapW30,
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      bookModel.title ?? "",
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.textStyle20.copyWith(
                        fontFamily: AssetsData.kGTSectraFineFont,
                      ),
                    ),
                    AppSizes.gapH3,
                    Text(
                      (bookModel.authorName != null &&
                              bookModel.authorName!.isNotEmpty)
                          ? bookModel.authorName!.first
                          : 'Unknown Author',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.textStyle14,
                    ),
                    AppSizes.gapH3,
                    Row(
                      children: [
                        Text(
                          'Free',
                          style: AppTextStyles.textStyle20.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),
                        RatingItemWidget(
                          ratingAvg: bookModel.ratingsAverage ?? 0.0,
                          ratingCount: bookModel.ratingsCount ?? 0,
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
