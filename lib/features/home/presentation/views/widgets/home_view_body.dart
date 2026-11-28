import 'package:bookify/core/constants/app_sizes.dart';
import 'package:bookify/core/theme/app_text_styles.dart';
import 'package:bookify/features/home/presentation/views/widgets/newest_list_view.dart';
import 'package:bookify/features/home/presentation/views/widgets/custom_app_bar.dart';
import 'package:bookify/features/home/presentation/views/widgets/featured_books_list_view.dart';
import 'package:material_ui/material_ui.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const CustomAppBar(),
          Expanded(
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: Column(
                    children: [
                      const FeaturedBooksListView(),
                      AppSizes.gapH20,
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Newest Books',
                          style: AppTextStyles.textStyle20.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      AppSizes.gapH20,
                    ],
                  ),
                ),
                const SliverFillRemaining(child: NewestListView()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
