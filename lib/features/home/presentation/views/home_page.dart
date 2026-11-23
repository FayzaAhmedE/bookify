import 'package:bookify/core/constants/app_sizes.dart';
import 'package:bookify/features/home/presentation/views/widgets/home_view_body.dart';
import 'package:material_ui/material_ui.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});
  static const String id = "HomeView";

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSizes.xl30),
        child: HomeViewBody(),
      ),
    );
  }
}
