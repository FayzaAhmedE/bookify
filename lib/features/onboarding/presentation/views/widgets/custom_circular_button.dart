import 'package:bookify/core/theme/app_colors.dart';
import 'package:bookify/features/onboarding/presentation/views/widgets/incomplete_circle_painter.dart';
import 'package:material_ui/material_ui.dart';

class CustomCircularButton extends StatelessWidget {
  const CustomCircularButton({super.key, this.onPressed});
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: IncompleteCirclePainter(
        color: Colors.white,
        strokeWidth: 3.0,
        sweepAngleDegrees: 270,
        startAngleDegrees: -90, // -90 starts at the top (12 o'clock)
      ),
      child: Padding(
        padding: const EdgeInsets.all(9),
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: AppColors.primaryDark,
            shape: const CircleBorder(),
            padding: const EdgeInsets.all(20),
          ),
          child: const Icon(
            Icons.arrow_forward_rounded,
            size: 50,
            color: AppColors.primaryDark,
          ),
        ),
      ),
    );
  }
}
