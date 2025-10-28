import 'package:ai_breathing_app/core/errors/failures.dart';
import 'package:ai_breathing_app/features/breathwork/domain/entities/breathwork_settings.dart';
import 'package:fpdart/fpdart.dart';
import 'package:ai_breathing_app/features/breathwork/domain/repositories/breathwork_settings_repository.dart';

class GetBreathworkSettingsUseCase {
  final BreathworkSettingsRepository repository;

  GetBreathworkSettingsUseCase(this.repository);

  Future<Either<Failure, BreathworkSettings>> call() async {
    return await repository.getSettings();
  }
}
