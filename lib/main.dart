import 'package:bookify/core/router/app_router.dart';
import 'package:bookify/core/theme/app_theme.dart';
import 'package:bookify/core/utils/service_locator.dart';
import 'package:bookify/features/home/data/repos/home_repo_implementation.dart';
import 'package:bookify/features/home/presentation/view_model/featured_books_cubit/featured_books_cubit.dart';
import 'package:bookify/features/home/presentation/view_model/newest_books_cubit/newest_books_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  setUpServiceLocator();
  runApp(const Bookify());
}

class Bookify extends StatelessWidget {
  const Bookify({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              FeaturedBooksCubit(homeRepo: getIt.get<HomeRepoImplementation>())
                ..fetchFeaturedBooks(),
        ),
        BlocProvider(
          create: (context) =>
              NewestBooksCubit(homeRepo: getIt.get<HomeRepoImplementation>())
                ..fetchNewestNooks(),
        ),
      ],
      child: MaterialApp.router(
        routerConfig: AppRouter.router,
        title: 'Bookify',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,

        // home:  const SplashView(),
      ),
    );
  }
}
