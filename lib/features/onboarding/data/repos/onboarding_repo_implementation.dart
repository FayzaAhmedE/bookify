import 'package:bookify/features/onboarding/data/repos/onboarding_repo.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingRepoImplementation implements OnboardingRepo {
  final SharedPreferences preferences;

  OnboardingRepoImplementation({required this.preferences});

  @override
  bool hasSeenOnboarding() {
    return preferences.getBool('hasSeenOnboarding') ?? false;
  }
  @override
  Future<void> completeOnboarding() async {
    await preferences.setBool('hasSeenOnboarding', true);
  }

}
