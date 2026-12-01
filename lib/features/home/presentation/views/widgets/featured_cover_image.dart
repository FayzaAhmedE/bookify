import 'package:bookify/core/utils/widgets/custom_loading_indecator.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

class FeaturedCoverImage extends StatelessWidget {
  const FeaturedCoverImage({super.key, required this.img});
  final String img;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: CachedNetworkImage(
        imageUrl: img,
        fit: BoxFit.cover,
        placeholder: (context, url) {
          return const CustomLoadingIndecator();
        },
        errorWidget: (context, url, error) {
          return Image.asset(
            'assets/images/placeholder_book.png',
            fit: BoxFit.contain,
          );
        },
      ),
    );
  }
}
