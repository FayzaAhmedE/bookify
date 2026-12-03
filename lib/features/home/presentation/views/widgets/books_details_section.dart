import 'package:bookify/core/constants/app_sizes.dart';
import 'package:bookify/core/theme/app_text_styles.dart';
import 'package:bookify/core/utils/extensions.dart';
import 'package:bookify/core/utils/service_locator.dart';
import 'package:bookify/core/utils/widgets/custom_error_widget.dart';
import 'package:bookify/core/utils/widgets/custom_loading_indecator.dart';
import 'package:bookify/features/Auth/presentation/views/widgets/custom_snack_bar.dart';
import 'package:bookify/features/home/data/models/book_model/book_model.dart';
import 'package:bookify/features/home/data/repos/home_repo_implementation.dart';
import 'package:bookify/features/home/presentation/view_model/book_details_cubit/book_details_cubit.dart';
import 'package:bookify/features/home/presentation/view_model/similar_books_cubit/similar_books_cubit.dart';
import 'package:bookify/features/home/presentation/views/helper/get_main_subject.dart';
import 'package:bookify/features/home/presentation/views/widgets/box_action.dart';
import 'package:bookify/features/home/presentation/views/widgets/featured_cover_image.dart';
import 'package:bookify/features/home/presentation/views/widgets/rating_item_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class BooksDetailsSection extends StatelessWidget {
  const BooksDetailsSection({super.key, required this.bookModel});
  final BookModel bookModel;

  @override
  Widget build(BuildContext context) {
    final bookKey = bookModel.key;

    if (bookKey == null || bookKey.isEmpty) {
      return const CustomErrorWidget(errMsg: 'Book details are unavailable.');
    }
    return BlocProvider(
      create: (context) =>
          BookDetailsCubit(getIt.get<HomeRepoImplementation>(), bookKey)
            ..fetchBookDetails(),
      child: BlocConsumer<BookDetailsCubit, BookDetailsState>(
        listener: (context, state) {
          if (state is BookDetailsSuccess) {
            final subject = getMainSubject(state.bookDetails.subjects);
            if (subject != null) {
              context.read<SimilarBooksCubit>().fetchSimilarBooks(
                subject: subject,
              );
            }
          }
        },
        builder: (context, state) {
          if (state is BookDetailsLoading) {
            return const CustomLoadingIndecator();
          } else if (state is BookDetailsSuccess) {
            return Column(
              children: [
                Center(
                  child: SizedBox(
                    height: context.screenHeight * 0.40,
                    child: AspectRatio(
                      aspectRatio: 0.7,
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
                  ),
                ),
                AppSizes.gapH30,
                Text(
                  bookModel.title ?? "No Title",
                  style: AppTextStyles.title24,
                  textAlign: TextAlign.center,
                ),
                AppSizes.gapH8,
                Text(
                  (bookModel.authorName != null &&
                          bookModel.authorName!.isNotEmpty)
                      ? bookModel.authorName!.first
                      : 'Unknown Author',
                  style: AppTextStyles.textStyle16.copyWith(
                    fontStyle: FontStyle.italic,
                    color: Colors.grey,
                  ),
                ),
                AppSizes.gapH8,
                RatingItemWidget(
                  ratingAvg: state.rating?.summary?.average ?? 0,
                  ratingCount: state.rating?.summary?.count ?? 0,
                ),
                AppSizes.gapH20,
                Theme(
                  data: Theme.of(context)
                      .copyWith(dividerColor: Colors.transparent),
                  child: ExpansionTile(
                    backgroundColor: Colors.white.withValues(alpha: 0.06),
                    collapsedBackgroundColor: Colors.white.withValues(
                      alpha: 0.06,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSizes.radiusMd12),
                    ),
                    collapsedShape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSizes.radiusMd12),
                    ),
                    tilePadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    iconColor: Colors.white70,
                    collapsedIconColor: Colors.grey,
                    title: Text(
                      'Description',
                      style: AppTextStyles.textStyle16.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          state.bookDetails.description ??
                              'No description available.',
                          style: AppTextStyles.textStyle14.copyWith(
                            color: Colors.grey[300],
                            height: 1.6,
                          ),
                          textAlign: TextAlign.start,
                        ),
                      ),
                    ],
                  ),
                ),
                AppSizes.gapH20,
                BoxAction(
                  onTap: () async {
                    final rawKey = bookModel.key;
                    if (rawKey == null || rawKey.trim().isEmpty) {
                      CustomSnackBar.showCustomSnackBar(
                        context,
                        'Book link is not available for this item.',
                        backgroundColor: const Color(0xFFD9534F),
                        icon: Icons.error_outline,
                      );
                      return;
                    }

                    final cleanKey = rawKey.replaceAll('.json', '').trim();
                    final normalizedPath = cleanKey.startsWith('/')
                        ? cleanKey
                        : '/$cleanKey';
                    final uri = Uri.parse(
                      'https://openlibrary.org$normalizedPath',
                    );

                    final launched = await launchUrl(
                      uri,
                      mode: LaunchMode.externalApplication,
                    );

                    if (!launched && context.mounted) {
                      CustomSnackBar.showCustomSnackBar(
                        context,
                        'Could not open the book page.',
                        backgroundColor: const Color(0xFFD9534F),
                        icon: Icons.error_outline,
                      );
                    }
                  },
                ),
              ],
            );
          } else if (state is BookDetailsFailure) {
            return CustomErrorWidget(errMsg: state.errMsg);
          } else {
            return const CustomErrorWidget(
              errMsg: "Oops there was an error, please try later!",
            );
          }
        },
      ),
    );
  }
}
