import 'package:bookify/features/home/presentation/views/widgets/newest_list_view_item.dart';
import 'package:material_ui/material_ui.dart';

class NewestListView extends StatelessWidget {
  const NewestListView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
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
