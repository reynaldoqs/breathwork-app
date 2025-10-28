class BreathworkGenerationRequest {
  final String prompt;
  final String? targetDuration; // e.g., "5 minutes", "10 minutes"
  final String? difficulty; // e.g., "beginner", "intermediate", "advanced"
  final String? goal; // e.g., "relaxation", "focus", "energy"

  const BreathworkGenerationRequest({
    required this.prompt,
    this.targetDuration,
    this.difficulty,
    this.goal,
  });

  BreathworkGenerationRequest copyWith({
    String? prompt,
    String? targetDuration,
    String? difficulty,
    String? goal,
  }) {
    return BreathworkGenerationRequest(
      prompt: prompt ?? this.prompt,
      targetDuration: targetDuration ?? this.targetDuration,
      difficulty: difficulty ?? this.difficulty,
      goal: goal ?? this.goal,
    );
  }
}
