import 'package:ai_breathing_app/core/errors/failures.dart';
import 'package:ai_breathing_app/features/breathwork/domain/entities/breathwork_settings.dart';
import 'package:ai_breathing_app/features/breathwork/domain/repositories/breathwork_settings_repository.dart';
import 'package:fpdart/fpdart.dart';

class SetSoundVoicePromptUseCase {
  final BreathworkSettingsRepository repository;

  SetSoundVoicePromptUseCase(this.repository);

  Future<Either<Failure, BreathworkSettings>> call(String voicePrompt) async {
    return await repository.setVoicePrompt(voicePrompt);
  }
}
