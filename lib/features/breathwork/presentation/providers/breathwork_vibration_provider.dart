import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vibration/vibration.dart';

part 'breathwork_vibration_provider.g.dart';

@riverpod
VibrationService vibrationService(Ref ref) {
  return VibrationService();
}

class VibrationService {
  Future<void> vibrate({int duration = 500}) async {
    final isAvailable = await Vibration.hasVibrator();
    if (isAvailable) {
      Vibration.vibrate(duration: duration);
    }
  }
}
