import 'package:bookify/core/router/app_router.dart';
import 'package:bookify/core/theme/app_theme.dart';
import 'package:bookify/core/utils/service_locator.dart';
import 'package:bookify/features/Auth/data/repos/auth_repo.dart';
import 'package:bookify/features/Auth/presentation/view_model/login_cubit/login_cubit.dart';
import 'package:bookify/features/Auth/presentation/view_model/signup_cubit/signup_cubit.dart';
import 'package:bookify/features/home/data/repos/home_repo_implementation.dart';
import 'package:bookify/features/home/presentation/view_model/featured_books_cubit/featured_books_cubit.dart';
import 'package:bookify/features/home/presentation/view_model/newest_books_cubit/newest_books_cubit.dart';
import 'package:bookify/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final preferences = await SharedPreferences.getInstance();

  getIt.registerSingleton<SharedPreferences>(preferences);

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
                ..fetchNewestBooks(),
        ),
        BlocProvider(
          create: (context) => LoginCubit(authRepo: getIt<AuthRepo>()),
        ),
        BlocProvider(
          create: (context) => SignupCubit(authRepo: getIt<AuthRepo>()),
        ),
      ],
      child: MaterialApp.router(
        routerConfig: AppRouter.router,
        title: 'Bookify',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
      ),
    );
  }
}
