import 'package:bookify/core/utils/extensions.dart';
import 'package:bookify/features/home/presentation/views/widgets/featured_cover_image.dart';
import 'package:material_ui/material_ui.dart';

class RecommendatioListView extends StatelessWidget {
  const RecommendatioListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: context.screenHeight * 0.18,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 10,
        itemBuilder: (context, index) {
          return const Padding(
            padding: EdgeInsets.symmetric(horizontal: 7),
            child: SizedBox(
              child: AspectRatio(aspectRatio: 0.6, child: FeaturedCoverImage(img: "")),
            ),
          );
        },
      ),
    );
  }
}
