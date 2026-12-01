import 'package:bookify/features/home/data/models/book_model/book_model.dart';
import 'package:bookify/features/search/presentation/views/widgets/search_list_view_item.dart';
import 'package:material_ui/material_ui.dart';

class SearchResultListView extends StatelessWidget {
  const SearchResultListView({super.key, required this.bookList});

  final List<BookModel> bookList;

  @override
  Widget build(BuildContext context) {
    if (bookList.isEmpty) {
      return const Center(
        child: Text('No books found.'),
      );
    }

    return ListView.builder(
      itemCount: bookList.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: SearchListViewItem(bookModel: bookList[index]),
        );
      },
    );
  }

}
