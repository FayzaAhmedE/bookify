import 'package:bookify/core/constants/app_sizes.dart';
import 'package:bookify/core/utils/extensions.dart';
import 'package:bookify/features/home/data/models/book_model/book_model.dart';
import 'package:bookify/features/home/presentation/views/widgets/featured_cover_image.dart';
import 'package:bookify/features/home/presentation/views/widgets/play_action_button.dart';
import 'package:material_ui/material_ui.dart';

class FeaturedItemWidget extends StatelessWidget {
  const FeaturedItemWidget({super.key, required this.img, required this.bookModel});
  final String img;
  final BookModel bookModel;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: SizedBox(
        height: context.screenHeight * 0.35,
        child: AspectRatio(
          aspectRatio: 0.7,
          child: Stack(
            alignment: Alignment.bottomRight,
            children: [
              Positioned.fill(child: FeaturedCoverImage(img: img)),
              Padding(
                padding:const EdgeInsets.all(AppSizes.sm8),
                child: PlayActionButton(bookModel: bookModel,),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
