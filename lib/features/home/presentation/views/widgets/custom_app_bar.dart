import 'package:bookify/core/constants/app_sizes.dart';
import 'package:bookify/core/constants/assets_data.dart';
import 'package:bookify/core/router/app_routes.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSizes.lg24),
          child: Image.asset(AssetsData.logoText, width: 120),
        ),
        IconButton(
          onPressed: () {
            GoRouter.of(context).push(AppRoutes.searchView);
          },
          icon: const Icon(Icons.search, size: AppSizes.xl30),
        ), // Image.asset(
      ],
    );
  }
}
