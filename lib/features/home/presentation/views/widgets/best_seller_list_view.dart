import 'package:bookify/features/home/presentation/views/widgets/best_seller_list_view_item.dart';
import 'package:material_ui/material_ui.dart';

class BestSellerListView extends StatelessWidget {
  const BestSellerListView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 12,
      itemBuilder: (context, index) {
        return const Padding(
          padding: EdgeInsets.only(bottom: 12),
          child: BestSellerListViewItem(),
        );
      },
    );
  }
}