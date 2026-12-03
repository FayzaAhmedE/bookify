abstract class OnboardingRepo {
  bool hasSeenOnboarding();

  Future<void> completeOnboarding();
}