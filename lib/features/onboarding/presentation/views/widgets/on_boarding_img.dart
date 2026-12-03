import 'package:bookify/core/utils/extensions.dart';
import 'package:material_ui/material_ui.dart';

class OnBoardingImage extends StatelessWidget {
  const OnBoardingImage({super.key, required this.img});
  final String img;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.screenHeight * 0.3,
      width: context.screenWidth * 0.7,
      decoration: BoxDecoration(
        image: DecorationImage(image: ExactAssetImage(img),
        fit: BoxFit.cover),
        color: Colors.white.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.deepOrange.withValues(alpha: 0.18),
            spreadRadius: 4,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
    );
  }
}