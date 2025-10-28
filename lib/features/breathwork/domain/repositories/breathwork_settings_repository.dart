import 'package:ai_breathing_app/features/breathwork/domain/entities/breathwork_settings.dart';
import 'package:ai_breathing_app/core/errors/failures.dart';
import 'package:fpdart/fpdart.dart';

abstract class BreathworkSettingsRepository {
  Future<Either<Failure, BreathworkSettings>> getSettings();
  Future<Either<Failure, BreathworkSettings>> setVolume(double volume);
  Future<Either<Failure, BreathworkSettings>> setVoiceType(VoiceType voiceType);
  Future<Either<Failure, BreathworkSettings>> setVoiceLanguage(String language);
  Future<Either<Failure, BreathworkSettings>> setVoicePrompt(
    String voicePrompts,
  );
  Future<Either<Failure, BreathworkSettings>> setVoiceSpeechRate(
    double speechRate,
  );
  Future<Either<Failure, BreathworkSettings>> setVoicePitch(double pitch);
  Future<Either<Failure, BreathworkSettings>> setSoundEnabled(bool enabled);
  Future<Either<Failure, BreathworkSettings>> setVibrationEnabled(bool enabled);
}
