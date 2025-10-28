import 'package:ai_breathing_app/features/onboarding/domain/entities/onboarding_slide.dart';

class OnboardingSlideModel extends OnboardingSlide {
  const OnboardingSlideModel({
    required super.title,
    required super.description,
    required super.image,
  });

  // Convert from JSON
  factory OnboardingSlideModel.fromJson(Map<String, dynamic> json) {
    return OnboardingSlideModel(
      title: json['title'] as String,
      description: json['description'] as String,
      image: json['image'] as String,
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {'title': title, 'description': description, 'image': image};
  }
}
