import 'package:shared_preferences/shared_preferences.dart';
import 'package:ai_breathing_app/features/onboarding/data/models/onboarding_slide_model.dart';

abstract class OnboardingLocalDataSource {
  Future<List<OnboardingSlideModel>> getOnboardingSlides();
  Future<void> setOnboardingSeen(bool seen);
  Future<bool> isOnboardingSeen();
}

class OnboardingLocalDataSourceImpl implements OnboardingLocalDataSource {
  final SharedPreferences sharedPreferences;

  static const String _onboardingSeenKey = 'onboarding_seen';

  OnboardingLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<List<OnboardingSlideModel>> getOnboardingSlides() async {
    return const [
      OnboardingSlideModel(
        title: 'Welcome to AI Breathing',
        description: 'A simple and effective way to improve your breathing.',
        image: 'assets/images/onboarding/onboarding_01.png',
      ),
      OnboardingSlideModel(
        title: 'Breathing Exercises',
        description:
            'Choose from a variety of breathing exercises to suit your needs.',
        image: 'assets/images/onboarding/onboarding_01.png',
      ),
      OnboardingSlideModel(
        title: 'Track Your Progress',
        description: 'Track your progress and see how far you have come.',
        image: 'assets/images/onboarding/onboarding_01.png',
      ),
      OnboardingSlideModel(
        title: 'Track Your Progress',
        description: 'Track your progress and see how far you have come.',
        image: 'assets/images/onboarding/onboarding_01.png',
      ),
    ];
  }

  @override
  Future<void> setOnboardingSeen(bool seen) async {
    await sharedPreferences.setBool(_onboardingSeenKey, seen);
  }

  @override
  Future<bool> isOnboardingSeen() async {
    return sharedPreferences.getBool(_onboardingSeenKey) ?? false;
  }
}
