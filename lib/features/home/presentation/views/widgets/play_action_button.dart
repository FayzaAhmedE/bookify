import 'package:bookify/core/constants/app_sizes.dart';
import 'package:bookify/core/router/app_routes.dart';
import 'package:bookify/core/theme/app_colors.dart';
import 'package:bookify/features/home/data/models/book_model/book_model.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class PlayActionButton extends StatelessWidget {
  const PlayActionButton({super.key, required this.bookModel});
  final BookModel bookModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSizes.radiusFull),
        color: AppColors.primaryLight.withValues(alpha: 0.4),
      ),
      child: IconButton(
        onPressed: () {
          GoRouter.of(context).push(AppRoutes.bookDetailsView
          , extra: bookModel);
        },
        icon: const Icon(Icons.menu_book_rounded, color: Color.fromARGB(221, 41, 41, 41),),
      ),
    );
  }
}
