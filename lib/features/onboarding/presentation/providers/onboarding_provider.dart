import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ai_breathing_app/features/onboarding/data/datasources/onboarding_local_data_source.dart';
import 'package:ai_breathing_app/features/onboarding/data/repositories/onboarding_repository_impl.dart';
import 'package:ai_breathing_app/features/onboarding/domain/usecases/get_onboarding_slides.dart';
import 'package:ai_breathing_app/features/onboarding/domain/entities/onboarding_slide.dart';
import 'package:shared_preferences/shared_preferences.dart';

final onboardingSlidesProvider = FutureProvider<List<OnboardingSlide>>((ref) async {
  // In real app, inject these properly. For now, construct manually.
  final prefs = await SharedPreferences.getInstance();
  final dataSource = OnboardingLocalDataSourceImpl(sharedPreferences: prefs);
  final repo = OnboardingRepositoryImpl(localDataSource: dataSource);
  final useCase = GetOnboardingSlides(repo);
  return useCase();
});
