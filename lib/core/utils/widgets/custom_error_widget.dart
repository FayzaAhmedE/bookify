import 'package:bookify/core/constants/app_sizes.dart';
import 'package:bookify/core/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

class CustomErrorWidget extends StatelessWidget {
  const CustomErrorWidget({
    super.key,
    required this.errMsg,
    this.onRetry,
  });

  final String errMsg;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.xl30,
          vertical: AppSizes.lg24,
        ),
        child: Container(
          padding: const EdgeInsets.all(AppSizes.lg24),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(AppSizes.radiusMd12),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.10),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.error_outline_rounded,
                color: Colors.amber[300],
                size: 36,
              ),
              AppSizes.gapH16,
              Text(
                errMsg,
                style: AppTextStyles.textStyle16.copyWith(
                  color: Colors.white.withValues(alpha: 0.88),
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              if (onRetry != null) ...[
                AppSizes.gapH16,
                TextButton.icon(
                  onPressed: onRetry,
                  icon: const Icon(Icons.refresh_rounded, size: 18),
                  label: const Text('Try Again'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}