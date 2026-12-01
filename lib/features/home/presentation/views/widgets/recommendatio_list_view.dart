import 'package:bookify/core/router/app_routes.dart';
import 'package:bookify/core/utils/extensions.dart';
import 'package:bookify/core/utils/widgets/custom_error_widget.dart';
import 'package:bookify/core/utils/widgets/custom_loading_indecator.dart';
import 'package:bookify/features/home/data/models/book_model/book_model.dart';
import 'package:bookify/features/home/presentation/view_model/similar_books_cubit/similar_books_cubit.dart';
import 'package:bookify/features/home/presentation/views/widgets/featured_cover_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class RecommendationListView extends StatelessWidget {
  const RecommendationListView({super.key, required this.bookModel});

  final BookModel bookModel;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SimilarBooksCubit, SimilarBooksState>(
      builder: (context, state) {
        if (state is SimilarBooksLoading) {
          return const CustomLoadingIndecator();
        } else if (state is SimilarBooksFailure) {
          return CustomErrorWidget(errMsg: state.errMsg);
        } else if (state is SimilarBooksSuccess) {
          return SizedBox(
            height: context.screenHeight * 0.18,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: (state.books.length <= 10)? state.books.length : 10,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 7),
                  child: SizedBox(
                    child: AspectRatio(
                      aspectRatio: 0.6,
                      child: InkWell(
                        onTap: () {
                          GoRouter.of(context).push(AppRoutes.bookDetailsView, extra: state.books[index]
                          );
                        },
                        child: FeaturedCoverImage(
                          img: bookModel.coverI == null
                              ? ''
                              : 'https://covers.openlibrary.org/b/id/${state.books[index].coverI}-L.jpg',
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        } else {
          return const SizedBox();
        }
      },
    );
  }
}
