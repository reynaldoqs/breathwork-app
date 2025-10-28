import 'package:ai_breathing_app/features/onboarding/domain/repositories/onboarding_repository.dart';

class SetOnboardingSeen {
  final OnboardingRepository repository;

  SetOnboardingSeen(this.repository);

  Future<void> call(bool seen) async {
    return await repository.setOnboardingSeen(seen);
  }
}
