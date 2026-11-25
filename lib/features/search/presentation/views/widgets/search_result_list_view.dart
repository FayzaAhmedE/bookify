import 'package:bookify/features/home/presentation/views/widgets/best_seller_list_view_item.dart';
import 'package:material_ui/material_ui.dart';

class SearchResultListView extends StatelessWidget {
  const SearchResultListView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 12,
      itemBuilder: (context, index) {
        return const Padding(
          padding: EdgeInsets.only(bottom: 12),
          child: BookListViewItem(),
        );
      },
    );
  }
}

