import 'dart:ui';

import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:ai_breathing_app/core/domain/entities/breathwork.dart';
import 'package:hugeicons/hugeicons.dart';

/// Utility class to get HugeIcons for BreathworkType
class BreathworkHelper {
  /// Returns the appropriate HugeIcon for a given BreathworkType
  static List<List<dynamic>> getIconForType(BreathworkType type) {
    switch (type) {
      case BreathworkType.square:
        return HugeIcons.strokeRoundedSquare;
      case BreathworkType.triangle:
        return HugeIcons.strokeRoundedTriangle;
      case BreathworkType.rectangle:
        return HugeIcons.strokeRoundedRectangular;
      case BreathworkType.wave:
        return HugeIcons.strokeRoundedWave;
      case BreathworkType.custom:
        return HugeIcons.strokeRoundedEdit01;
      case BreathworkType.ai:
        return HugeIcons.strokeRoundedArtificialIntelligence04;
    }
  }

  static Color getColorForType(BreathworkType type, AppCustomColors colors) {
    switch (type) {
      case BreathworkType.square:
        return colors.amber;
      case BreathworkType.triangle:
        return colors.blueDust;
      case BreathworkType.rectangle:
        return colors.coral;
      case BreathworkType.wave:
        return colors.sage;
      case BreathworkType.custom:
        return colors.foregroundWeak;
      case BreathworkType.ai:
        return colors.mauve;
    }
  }

  /// Returns a descriptive name for the BreathworkType
  static String getTypeDisplayName(BreathworkType type) {
    switch (type) {
      case BreathworkType.square:
        return 'Square Breathing';
      case BreathworkType.triangle:
        return 'Triangle Breathing';
      case BreathworkType.rectangle:
        return 'Rectangle Breathing';
      case BreathworkType.wave:
        return 'Wave Breathing';
      case BreathworkType.custom:
        return 'Custom';
      case BreathworkType.ai:
        return 'AI Breathing';
    }
  }

  static String getPhaseDisplayName(BreathworkPhase phase) {
    switch (phase) {
      case BreathworkPhase.inhale:
        return 'Inhale';
      case BreathworkPhase.hold:
        return 'Hold';
      case BreathworkPhase.exhale:
        return 'Exhale';
      case BreathworkPhase.completed:
        return 'Completed';
      case BreathworkPhase.ready:
        return 'Ready';
    }
  }
}
