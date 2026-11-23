import 'package:bookify/core/theme/app_theme.dart';
import 'package:bookify/features/home/presentation/views/book_details_view.dart';
import 'package:bookify/features/home/presentation/views/home_page.dart';
import 'package:bookify/features/splash/presentation/views/splash_view.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
void main() {
  runApp(const Bookify());
}

class Bookify extends StatelessWidget {
  const Bookify({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bookify',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      routes:  {
        "HomeView" :(context) => const HomeView(),
        "BookDetailsView" :(context) => const BookDetailsView(),
      },
      home:  const SplashView(),
    );
  }
}


