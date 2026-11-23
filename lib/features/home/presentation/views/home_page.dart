import 'package:bookify/features/home/presentation/views/widgets/home_view_body.dart';
import 'package:material_ui/material_ui.dart';
class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: HomeViewBody(),
    );
  }
}