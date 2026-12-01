import 'package:bookify/core/constants/app_sizes.dart';
import 'package:bookify/core/constants/assets_data.dart';
import 'package:bookify/core/theme/app_text_styles.dart';
import 'package:bookify/core/utils/widgets/custom_error_widget.dart';
import 'package:bookify/core/utils/widgets/custom_loading_indecator.dart';
import 'package:bookify/features/search/presentation/view_model/search_cubit/search_cubit.dart';
import 'package:bookify/features/search/presentation/views/widgets/search_result_list_view.dart';
import 'package:bookify/features/search/presentation/views/widgets/custom_text_field.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class SearchViewBody extends StatelessWidget {
  const SearchViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomTextField(
            onSubmitted: (value) {
              context.read<SearchCubit>().searchBooks(value);
            },
          ),
          const SizedBox(height: 30),
          Text(
            'Results',
            style: AppTextStyles.textStyle20.copyWith(
              fontFamily: AssetsData.kGTSectraFineFont,
              fontSize: 24,
            ),
          ),
          AppSizes.gapH16,
          Expanded(
            child: BlocBuilder<SearchCubit, SearchCubitState>(
              builder: (context, state) {
                if (state is SearchLoading) {
                  return const CustomLoadingIndecator();
                } else if (state is SearchFailure) {
                  return CustomErrorWidget(errMsg: state.errMsg);
                } else if (state is SearchEmpty) {
                  return Center(
                    child: Text(
                      state.queryOrCategory != null
                          ? 'No books found for "${state.queryOrCategory}".'
                          : 'No books found.',
                      textAlign: TextAlign.center,
                    ),
                  );
                } else if (state is SearchSuccess) {
                  return SearchResultListView(bookList: state.books);
                } else {
                  return const Center(
                    child: Text('Type a book title or category to search.'),
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
