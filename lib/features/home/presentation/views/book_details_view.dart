import 'package:bookify/core/constants/app_sizes.dart';
import 'package:bookify/core/theme/app_colors.dart';
import 'package:bookify/core/theme/app_text_styles.dart';
import 'package:bookify/core/utils/extensions.dart';
import 'package:bookify/core/utils/service_locator.dart';
import 'package:bookify/features/home/data/models/book_model/book_model.dart';
import 'package:bookify/features/home/data/repos/home_repo_implementation.dart';
import 'package:bookify/features/home/presentation/view_model/similar_books_cubit/similar_books_cubit.dart';
import 'package:bookify/features/home/presentation/views/widgets/books_details_section.dart';
import 'package:bookify/features/home/presentation/views/widgets/recommendatio_list_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class BookDetailsView extends StatelessWidget {
  const BookDetailsView({super.key, required this.bookModel});
  final BookModel bookModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        leading: IconButton(
          onPressed: () {
            GoRouter.of(context).pop();
          },
          icon: const Icon(
            Icons.close_rounded,
            color: AppColors.primaryLight,
            size: 30,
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
                size: AppSizes.xl30,
              ),
            ),
          ),
        ],
      ),

      body: BlocProvider(
        create: (context) =>
            SimilarBooksCubit(getIt.get<HomeRepoImplementation>()),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 18,
                ),
                child: Column(
                  children: [
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: context.screenHeight * 0.6,
                      ),
                      child: BooksDetailsSection(bookModel: bookModel),
                    ),
                    AppSizes.gapH20,
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'You can also see',
                        style: AppTextStyles.textStyle18,
                      ),
                    ),
                    SafeArea(
                      child: RecommendationListView(bookModel: bookModel),
                    ),
                    // AppSizes.gapH30,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
