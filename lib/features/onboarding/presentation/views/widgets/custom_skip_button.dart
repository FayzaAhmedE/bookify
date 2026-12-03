import 'package:bookify/core/theme/app_colors.dart';
import 'package:bookify/core/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

class CustomSkipButton extends StatelessWidget {
  const CustomSkipButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Align(
        alignment: Alignment.centerRight,
        child: SizedBox(
          width: 100,
          child: ElevatedButton(
            onPressed: onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.textPrimaryDark,
              textStyle: AppTextStyles.textStyle16,
            ),
            child: const Text('Skip'),
          ),
        ),
      ),
    );
  }
}
