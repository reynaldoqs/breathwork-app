import 'package:ai_breathing_app/features/onboarding/data/datasources/onboarding_local_data_source.dart';
import 'package:ai_breathing_app/features/onboarding/domain/entities/onboarding_slide.dart';
import 'package:ai_breathing_app/features/onboarding/domain/repositories/onboarding_repository.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  final OnboardingLocalDataSource localDataSource;

  OnboardingRepositoryImpl({required this.localDataSource});

  @override
  Future<List<OnboardingSlide>> getOnboardingSlides() async {
    return await localDataSource.getOnboardingSlides();
  }

  @override
  Future<void> setOnboardingSeen(bool seen) async {
    await localDataSource.setOnboardingSeen(seen);
  }

  @override
  Future<bool> isOnboardingSeen() async {
    return await localDataSource.isOnboardingSeen();
  }
}
