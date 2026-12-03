import 'package:bookify/core/router/app_routes.dart';
import 'package:bookify/core/utils/service_locator.dart';
import 'package:bookify/features/Auth/presentation/views/login_view.dart';
import 'package:bookify/features/Auth/presentation/views/signup_view.dart';
import 'package:bookify/features/home/data/models/book_model/book_model.dart';
import 'package:bookify/features/home/data/repos/home_repo_implementation.dart';
import 'package:bookify/features/home/presentation/view_model/similar_books_cubit/similar_books_cubit.dart';
import 'package:bookify/features/home/presentation/views/book_details_view.dart';
import 'package:bookify/features/home/presentation/views/home_page.dart';
import 'package:bookify/features/onboarding/presentation/views/onboarding_view.dart';
import 'package:bookify/features/search/presentation/views/search_view.dart';
import 'package:bookify/features/splash/presentation/views/splash_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

abstract class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (BuildContext context, GoRouterState state) {
          return const SplashView();
        },
        routes: [
          GoRoute(
            path: AppRoutes.signup,
            builder: (BuildContext context, GoRouterState state) {
              return const SignUpView();
            },
          ),
          GoRoute(
            path: AppRoutes.login,
            builder: (BuildContext context, GoRouterState state) {
              return const LoginView();
            },
          ),
          GoRoute(
            path: AppRoutes.homeView,
            builder: (BuildContext context, GoRouterState state) {
              return const HomeView();
            },
          ),
          GoRoute(
            path: AppRoutes.bookDetailsView,
            builder: (BuildContext context, GoRouterState state) {
              final book = state.extra as BookModel;
              return BlocProvider(
                create: (context) =>
                    SimilarBooksCubit(getIt.get<HomeRepoImplementation>()),
                child: BookDetailsView(bookModel: book),
              );
            },
          ),
          GoRoute(
            path: AppRoutes.searchView,
            builder: (BuildContext context, GoRouterState state) {
              return const SearchView();
            },
          ),
          GoRoute(
            path: AppRoutes.onBoarding,
            builder: (BuildContext context, GoRouterState state) {
              return const OnboardingView();
            },
          ),
        ],
      ),
    ],
  );
}
