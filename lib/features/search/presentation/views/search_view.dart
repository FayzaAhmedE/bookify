import 'package:bookify/core/theme/app_text_styles.dart';
import 'package:bookify/core/utils/service_locator.dart';
import 'package:bookify/features/search/model/repos/search_repo_implementation.dart';
import 'package:bookify/features/search/presentation/view_model/search_cubit/search_cubit.dart';
import 'package:bookify/features/search/presentation/views/widgets/search_view_body.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
      body: BlocProvider(
        create: (context) => SearchCubit(getIt.get<SearchRepoImplementation>()),
        child: const SearchViewBody(),
      ),
    );
  }
}
