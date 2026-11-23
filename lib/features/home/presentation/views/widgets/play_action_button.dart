import 'package:bookify/core/constants/app_sizes.dart';
import 'package:bookify/core/theme/app_colors.dart';
import 'package:bookify/features/home/presentation/views/book_details_view.dart';
import 'package:material_ui/material_ui.dart';

class PlayActionButton extends StatelessWidget {
  const PlayActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSizes.radiusFull),
        color: AppColors.primaryLight.withValues(alpha: 0.4),
      ),
      child: IconButton(
        onPressed: () {
          Navigator.pushNamed(context, BookDetailsView.id);
        },
        icon: const Icon(Icons.play_arrow),
      ),
    );
  }
}
