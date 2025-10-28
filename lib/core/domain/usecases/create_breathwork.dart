import 'package:ai_breathing_app/core/domain/entities/breathwork.dart';

class CreateBreathworkUseCase {
  Breathwork call(CreateBreathworkParams params) {
    final breathwork = Breathwork.validated(
      id: _generateId(),
      type: params.type,
      name: params.name,
      description: params.description,
      phases: params.phases,
      goal: params.goal,
      difficulty: params.difficulty ?? 1,
      repetitions: params.repetitions ?? 1,
      tags: params.tags ?? const [],
    );

    return breathwork;
  }

  String _generateId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }
}

class CreateBreathworkParams {
  final String name;
  final String description;
  final List<BreathingPhase> phases;
  final BreathworkType type;
  final String? goal;
  final int? difficulty;
  final int? repetitions;
  final List<String>? tags;

  const CreateBreathworkParams({
    required this.name,
    required this.description,
    required this.phases,
    required this.type,
    this.goal,
    this.difficulty,
    this.repetitions,
    this.tags,
  });
}
