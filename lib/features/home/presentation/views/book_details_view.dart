import 'package:bookify/core/constants/app_sizes.dart';
import 'package:bookify/core/theme/app_colors.dart';
import 'package:bookify/core/theme/app_text_styles.dart';
import 'package:bookify/features/home/data/models/book_model/book_model.dart';
import 'package:bookify/features/home/presentation/views/widgets/books_details_section.dart';
import 'package:bookify/features/home/presentation/views/widgets/recommendatio_list_view.dart';
import 'package:material_ui/material_ui.dart';

class BookDetailsView extends StatelessWidget {
  const BookDetailsView({super.key, required this.bookModel});
  static const id = "BookDetailsView";
  final BookModel bookModel;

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
            icon: const Icon(
              Icons.close_rounded,
              color: AppColors.primaryLight,
              size: AppSizes.xl30,
            ),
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

      body: CustomScrollView(
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  BooksDetailsSection(bookModel: bookModel),
                  AppSizes.gapH20,
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'You can also see',
                      style: AppTextStyles.textStyle18,
                    ),
                  ),
                  const Expanded(child: AppSizes.gapH16),
                  RecommendatioListView(),
                  AppSizes.gapH30,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
