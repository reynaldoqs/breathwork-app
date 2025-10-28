class Breathwork {
  final String id;
  final BreathworkType type;
  final String name;
  final String description;
  final List<BreathingPhase> phases;
  final String? goal;
  // 1 = easy, 2 = medium, 3 = hard
  final int difficulty;
  final int repetitions;
  final List<String> tags;

  const Breathwork({
    required this.id,
    required this.type,
    required this.name,
    required this.description,
    required this.phases,
    this.goal,
    this.difficulty = 1,
    this.repetitions = 1,
    this.tags = const [],
  });

  Duration get totalDuration {
    return phases.fold(
          Duration.zero,
          (sum, phase) => sum + Duration(seconds: phase.duration),
        ) *
        repetitions;
  }

  factory Breathwork.validated({
    required String id,
    required BreathworkType type,
    required String name,
    required String description,
    required List<BreathingPhase> phases,
    required String? goal,
    required int difficulty,
    required int repetitions,
    required List<String> tags,
  }) {
    final validationResult = _validatePhases(phases);
    if (!validationResult.isValid) {
      throw BreathworkValidationException(validationResult.errors);
    }

    return Breathwork(
      id: id,
      type: type,
      name: name,
      description: description,
      phases: phases,
      goal: goal,
      difficulty: difficulty,
      repetitions: repetitions,
      tags: tags,
    );
  }

  static BreathworkValidationResult _validatePhases(
    List<BreathingPhase> phases,
  ) {
    final errors = <String>[];

    if (phases.isEmpty) {
      errors.add('Phases cannot be empty');
      return BreathworkValidationResult(isValid: false, errors: errors);
    }

    if (phases.first.phase != BreathworkPhase.inhale) {
      errors.add('First phase must be "inhale"');
    }

    if (phases.last.phase != BreathworkPhase.exhale) {
      errors.add('Last phase must be "exhale"');
    }

    for (int i = 0; i < phases.length - 1; i++) {
      final currentPhase = phases[i].phase;
      final nextPhase = phases[i + 1].phase;

      if (currentPhase == BreathworkPhase.inhale) {
        if (nextPhase != BreathworkPhase.hold &&
            nextPhase != BreathworkPhase.exhale) {
          errors.add(
            'After "inhale" must come "hold" or "exhale" (position ${i + 1})',
          );
        }
      }
    }

    return BreathworkValidationResult(isValid: errors.isEmpty, errors: errors);
  }

  BreathworkValidationResult validatePhases() {
    return _validatePhases(phases);
  }
}

enum BreathworkPhase { inhale, hold, exhale, completed, ready }

enum BreathworkType { square, triangle, rectangle, wave, custom, ai }

class BreathingPhase {
  final BreathworkPhase phase;
  final int duration;
  const BreathingPhase({required this.phase, required this.duration});
}

class BreathworkValidationResult {
  final bool isValid;
  final List<String> errors;

  const BreathworkValidationResult({
    required this.isValid,
    required this.errors,
  });
}

class BreathworkValidationException implements Exception {
  final List<String> errors;

  const BreathworkValidationException(this.errors);

  @override
  String toString() {
    return 'BreathworkValidationException: ${errors.join(', ')}';
  }
}
