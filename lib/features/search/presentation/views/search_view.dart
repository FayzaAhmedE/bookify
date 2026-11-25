import 'package:bookify/core/theme/app_text_styles.dart';
import 'package:bookify/features/search/presentation/views/widgets/search_view_body.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        leading: IconButton(
          onPressed: () {
            GoRouter.of(context).pop();
          },
          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
        ),
        title: Text(
          'Search',
          style: AppTextStyles.button.copyWith(color: Colors.white),
        ),
      ),
      body: const SearchViewBody(),
    );
  }
}
