import 'package:ai_breathing_app/core/errors/failures.dart';
import 'package:ai_breathing_app/features/breathwork/data/datasources/breathwork_sound_config_local_source.dart';
import 'package:ai_breathing_app/features/breathwork/domain/entities/breathwork_settings.dart';
import 'package:ai_breathing_app/features/breathwork/domain/repositories/breathwork_settings_repository.dart';
import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';

class BreathworkSettingsRepositoryImpl implements BreathworkSettingsRepository {
  final BreathworkSettingsLocalSource localSource;

  BreathworkSettingsRepositoryImpl({required this.localSource});

  @override
  Future<Either<Failure, BreathworkSettings>> getSettings() async {
    try {
      final settings = await localSource.getSettings();
      return right(settings);
    } catch (e) {
      return left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, BreathworkSettings>> setSoundEnabled(
    bool enabled,
  ) async {
    try {
      final settings = await localSource.setSoundEnabled(enabled);
      return right(settings);
    } catch (e) {
      debugPrint(e.toString());
      return left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, BreathworkSettings>> setVoiceLanguage(
    String language,
  ) async {
    try {
      final settings = await localSource.setVoiceLanguage(language);
      return right(settings);
    } catch (e) {
      return left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, BreathworkSettings>> setVoicePitch(
    double pitch,
  ) async {
    try {
      final settings = await localSource.setVoicePitch(pitch);
      return right(settings);
    } catch (e) {
      return left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, BreathworkSettings>> setVoicePrompt(
    String voicePrompts,
  ) async {
    try {
      final settings = await localSource.setVoicePrompt(voicePrompts);
      return right(settings);
    } catch (e) {
      return left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, BreathworkSettings>> setVoiceSpeechRate(
    double speechRate,
  ) async {
    try {
      final settings = await localSource.setVoiceSpeechRate(speechRate);
      return right(settings);
    } catch (e) {
      return left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, BreathworkSettings>> setVoiceType(
    VoiceType voiceType,
  ) async {
    try {
      final settings = await localSource.setVoiceType(voiceType);
      return right(settings);
    } catch (e) {
      return left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, BreathworkSettings>> setVolume(double volume) async {
    try {
      final settings = await localSource.setVolume(volume);
      return right(settings);
    } catch (e) {
      return left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, BreathworkSettings>> setVibrationEnabled(
    bool enabled,
  ) async {
    try {
      final settings = await localSource.setVibrationEnabled(enabled);
      return right(settings);
    } catch (e) {
      return left(ServerFailure(message: e.toString()));
    }
  }
}
