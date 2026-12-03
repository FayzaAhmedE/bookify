import 'package:bookify/core/constants/app_sizes.dart';
import 'package:bookify/core/router/app_routes.dart';
import 'package:bookify/core/utils/service_locator.dart';
import 'package:bookify/features/onboarding/data/repos/onboarding_repo.dart';
import 'package:bookify/features/onboarding/presentation/models/on_boarding_model.dart';
import 'package:bookify/features/onboarding/presentation/views/widgets/custom_circular_button.dart';
import 'package:bookify/features/onboarding/presentation/views/widgets/custom_skip_button.dart';
import 'package:bookify/features/onboarding/presentation/views/widgets/on_boarding_page_item.dart';
import 'package:bookify/features/onboarding/presentation/views/widgets/page_indicator.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  late final PageController pageController;
  int currentIndex = 0;

   @override
  void initState() {
    super.initState();
    pageController = PageController(
      initialPage: 0,
      viewportFraction: 1.0, // Set < 1.0 (e.g., 0.85) to peek at adjacent pages
    );
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  Future<void> completeOnboarding() async {
    await getIt<OnboardingRepo>().completeOnboarding();

    if (!mounted) return;

    context.go(AppRoutes.homeView);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Column(
            children: [
              CustomSkipButton(onPressed: completeOnboarding),
              const SizedBox(height: 16),
              Expanded(
                child: PageView.builder(
                  controller: pageController,
                  itemCount: kOnBoardingPages.length,
                  onPageChanged: (index) {
                    setState(() {
                      currentIndex = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    return OnboardingPageItem(model: kOnBoardingPages[index]);
                  },
                ),
              ),
              AppSizes.gapH16,
              PageDotsIndicator(currentIndex: currentIndex),
              const SizedBox(height: 16),
              CustomCircularButton(
                onPressed: () {
                  if (currentIndex < kOnBoardingPages.length - 1) {
                    pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                    
                  } else {
                    completeOnboarding();
                  }
                },
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
