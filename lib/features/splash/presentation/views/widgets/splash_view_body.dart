import 'dart:async';

import 'package:bookify/core/constants/assets_data.dart';
import 'package:bookify/features/home/presentation/views/home_page.dart';
import 'package:bookify/features/splash/presentation/views/widgets/smile_arc_painter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

class SplashViewBody extends StatefulWidget {
  final Widget nextScreen;

  const SplashViewBody({super.key, required this.nextScreen});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller;
  late final Animation<double> logoFade;
  late final Animation<double> logoScale;
  late final Animation<double> smileProgress;

  @override
  void initState() {
    super.initState();

    initSplashAnimation();

    navigateToHome();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, _) {
          return Stack(
            alignment: Alignment.center,
            children: [
              Opacity(
                opacity: logoFade.value,
                child: Transform.scale(
                  scale: logoScale.value,
                  child: Image.asset(
                    AssetsData.logo,
                    width: 320,
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              Transform.translate(
                offset: const Offset(-22, 63),
                child: SizedBox(
                  width: 46,
                  height: 18,
                  child: CustomPaint(
                    painter: SmileArcPainter(
                      progress: smileProgress.value,
                      color: Colors.white,
                      strokeWidth: 2.5,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void initSplashAnimation() {
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    logoFade = CurvedAnimation(
      parent: controller,
      curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
    );

    logoScale = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(
        parent: controller,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOutCubic),
      ),
    );

    smileProgress = CurvedAnimation(
      parent: controller,
      curve: const Interval(0.45, 1.0, curve: Curves.easeInOut),
    );

    controller.forward();
  }

  void navigateToHome() {
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;

      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              const HomeView(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      );
    });
  }
}
