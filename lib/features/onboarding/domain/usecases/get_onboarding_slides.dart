import 'package:ai_breathing_app/features/onboarding/domain/entities/onboarding_slide.dart';
import 'package:ai_breathing_app/features/onboarding/domain/repositories/onboarding_repository.dart';

class GetOnboardingSlides {
  final OnboardingRepository repository;

  GetOnboardingSlides(this.repository);

  Future<List<OnboardingSlide>> call() async {
    return await repository.getOnboardingSlides();
  }
}
