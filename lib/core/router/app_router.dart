import 'package:bookify/core/router/app_routes.dart';
import 'package:bookify/features/home/presentation/views/book_details_view.dart';
import 'package:bookify/features/home/presentation/views/home_page.dart';
import 'package:bookify/features/splash/presentation/views/splash_view.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

abstract class AppRouter {
  static final GoRouter router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (BuildContext context, GoRouterState state) {
          return const SplashView();
        },
        routes: [
          GoRoute(
            path: AppRoutes.homeView,
            builder: (BuildContext context, GoRouterState state) {
              return const HomeView();
            },
          ),
          GoRoute(
            path: AppRoutes.bookDetailsView,
            builder: (BuildContext context, GoRouterState state) {
              return const BookDetailsView();
            },
          ),
        ],
      ),
    ],
  );
}
