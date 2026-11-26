import 'package:bookify/core/constants/app_sizes.dart';
import 'package:bookify/core/utils/extensions.dart';
import 'package:bookify/features/home/presentation/views/widgets/featured_item_widget.dart';
import 'package:material_ui/material_ui.dart';

class FeaturedBooksListView extends StatelessWidget {
  const FeaturedBooksListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: context.screenHeight * 0.35,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 4,
        itemBuilder: (context, index) {
          return const Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSizes.sm8),
            child: FeaturedItemWidget(),
          );
        },
      ),
    );
  }
}
