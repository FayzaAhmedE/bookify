import 'package:bookify/features/home/presentation/views/widgets/featured_cover_image.dart';
import 'package:flutter/widgets.dart';

class BookDetailsViewBody extends StatelessWidget {
  const BookDetailsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        FeaturedCoverImage(),
      ],
    );
  }
}