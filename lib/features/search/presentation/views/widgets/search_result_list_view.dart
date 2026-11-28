import 'package:bookify/features/home/data/models/book_model/book_model.dart';
import 'package:bookify/features/home/presentation/views/widgets/newest_list_view_item.dart';
import 'package:material_ui/material_ui.dart';

class SearchResultListView extends StatelessWidget {
  const SearchResultListView({super.key});

  @override
  Widget build(BuildContext context) {
    List<BookModel> books = [];
    return ListView.builder(
      itemCount: 12,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: BookListViewItem(bookModel: books[index],),
        );
      },
    );
  }
}
