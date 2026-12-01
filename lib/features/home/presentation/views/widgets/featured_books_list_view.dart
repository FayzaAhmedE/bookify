import 'package:bookify/core/constants/app_sizes.dart';
import 'package:bookify/core/utils/extensions.dart';
import 'package:bookify/core/utils/widgets/custom_loading_indecator.dart';
import 'package:bookify/features/home/data/models/book_model/book_model.dart';
import 'package:bookify/features/home/presentation/view_model/featured_books_cubit/featured_books_cubit.dart';
import 'package:bookify/core/utils/widgets/custom_error_widget.dart';
import 'package:bookify/features/home/presentation/views/widgets/featured_item_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class FeaturedBooksListView extends StatelessWidget {
  const FeaturedBooksListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FeaturedBooksCubit, FeaturedBooksState>(
      builder: (context, state) {
        if (state is FeaturedBooksSuccess) {
          List<BookModel> books = state.books;
          return SizedBox(
            height: context.screenHeight * 0.35,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: books.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSizes.sm8),
                  child: FeaturedItemWidget(
                    bookModel: books[index],
                    img:
                        "https://covers.openlibrary.org/b/id/${books[index].coverI}-L.jpg",
                  ),
                );
              },
            ),
          );
        } else if (state is FeaturedBooksFailure) {
          return CustomErrorWidget(errMsg: state.errMsg);
        } else {
          return const CustomLoadingIndecator();
        }
      },
    );
  }
}
