import 'package:bookify/core/constants/app_sizes.dart';
import 'package:bookify/core/theme/app_text_styles.dart';
import 'package:bookify/features/home/presentation/views/widgets/custom_app_bar.dart';
import 'package:bookify/features/home/presentation/views/widgets/featured_books_list_view.dart';
import 'package:flutter/material.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.lg),
      child: Column(
        children: [
          CustomAppBar(),
          FeaturedBooksListView(),
          AppSizes.gapH24,
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Best Seller',
              style: AppTextStyles.h2,
            ),
          ),
        ],
      ),
    );
  }
}
