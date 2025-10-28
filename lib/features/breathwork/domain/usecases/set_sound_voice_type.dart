import 'package:ai_breathing_app/core/errors/failures.dart';
import 'package:ai_breathing_app/features/breathwork/domain/entities/breathwork_settings.dart';
import 'package:ai_breathing_app/features/breathwork/domain/repositories/breathwork_settings_repository.dart';
import 'package:fpdart/fpdart.dart';

class SetSoundVoiceTypeUseCase {
  final BreathworkSettingsRepository repository;

  SetSoundVoiceTypeUseCase(this.repository);

  Future<Either<Failure, BreathworkSettings>> call(VoiceType voiceType) async {
    return await repository.setVoiceType(voiceType);
  }
}
