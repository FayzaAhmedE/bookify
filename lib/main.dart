import 'package:bookify/core/router/app_router.dart';
import 'package:bookify/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';
void main() {
  runApp(const Bookify());
}

class Bookify extends StatelessWidget {
  const Bookify({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter.router,
      title: 'Bookify',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,

      // home:  const SplashView(),
    );
  }
}


