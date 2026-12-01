import 'package:bookify/features/splash/presentation/views/widgets/splash_view_body.dart';
import 'package:material_ui/material_ui.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SplashViewBody());
  }
}
