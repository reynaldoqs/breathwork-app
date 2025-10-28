import 'package:ai_breathing_app/features/onboarding/domain/entities/onboarding_slide.dart';

abstract class OnboardingRepository {
  Future<List<OnboardingSlide>> getOnboardingSlides();
  Future<void> setOnboardingSeen(bool seen);
  Future<bool> isOnboardingSeen();
}
