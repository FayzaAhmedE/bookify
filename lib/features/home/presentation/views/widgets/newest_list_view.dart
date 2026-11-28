import 'package:bookify/core/utils/widgets/custom_error_widget.dart';
import 'package:bookify/core/utils/widgets/custom_loading_indecator.dart';
import 'package:bookify/features/home/presentation/view_model/newest_books_cubit/newest_books_cubit.dart';
import 'package:bookify/features/home/presentation/views/widgets/newest_list_view_item.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class NewestListView extends StatelessWidget {
  const NewestListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewestBooksCubit, NewestBooksState>(
      builder: (context, state) {
        if (state is NewestBooksSuccess) {
          return ListView.builder(
            // physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: state.books.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: BookListViewItem(bookModel: state.books[index]),
              );
            },
          );
        } else if (state is NewestBooksFailure) {
          return CustomErrorWidget(errMsg: state.errMsg);
        } else {
          return const CustomLoadingIndecator();
        }
      },
    );
  }
}
