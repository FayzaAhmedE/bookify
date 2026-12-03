import 'package:bookify/core/API/api_service.dart';
import 'package:bookify/features/Auth/data/repos/auth_repo.dart';
import 'package:bookify/features/Auth/data/repos/auth_repo_implementation.dart';
import 'package:bookify/features/home/data/repos/home_repo.dart';
import 'package:bookify/features/home/data/repos/home_repo_implementation.dart';
import 'package:bookify/features/onboarding/data/repos/onboarding_repo.dart';
import 'package:bookify/features/onboarding/data/repos/onboarding_repo_implementation.dart';
import 'package:bookify/features/search/model/repos/search_repo_implementation.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final getIt = GetIt.instance;

void setUpServiceLocator() {
  getIt.registerSingleton<ApiService>(ApiService(Dio()));

  getIt.registerSingleton<HomeRepoImplementation>(
    HomeRepoImplementation(getIt.get<ApiService>()),
  );

  getIt.registerSingleton<SearchRepoImplementation>(
    SearchRepoImplementation(apiService: getIt.get<ApiService>()),
  );

  getIt.registerLazySingleton<AuthRepo>(
  () => AuthRepoImplementation(),
);

  getIt.registerSingleton<AuthRepoImplementation>(AuthRepoImplementation());

  getIt.registerLazySingleton<OnboardingRepo>(
  () => OnboardingRepoImplementation(
    preferences: getIt<SharedPreferences>(),
  ),
);
}
