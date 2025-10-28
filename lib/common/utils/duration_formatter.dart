/// Utility class to format Duration objects
class DurationFormatter {
  /// Formats a Duration into a human-readable string
  /// Examples:
  /// - 30 seconds -> "30s"
  /// - 1 minute 30 seconds -> "1m 30s"
  /// - 2 minutes -> "2m"
  /// - 1 hour 5 minutes -> "1h 5m"
  static String format(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);

    final parts = <String>[];

    if (hours > 0) {
      parts.add('${hours}h');
    }

    if (minutes > 0) {
      parts.add('${minutes}m');
    }

    if (seconds > 0 || parts.isEmpty) {
      parts.add('${seconds}s');
    }

    return parts.join(' ');
  }

  /// Formats a Duration into MM:SS format
  /// Examples:
  /// - 30 seconds -> "00:30"
  /// - 1 minute 30 seconds -> "01:30"
  /// - 65 seconds -> "01:05"
  static String formatMinutesSeconds(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds.remainder(60);
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  /// Formats a Duration into a compact format
  /// Examples:
  /// - 30 seconds -> "30s"
  /// - 90 seconds -> "1.5m"
  /// - 3600 seconds -> "1h"
  static String formatCompact(Duration duration) {
    final totalSeconds = duration.inSeconds;

    if (totalSeconds < 60) {
      return '${totalSeconds}s';
    } else if (totalSeconds < 3600) {
      final minutes = totalSeconds / 60;
      if (minutes % 1 == 0) {
        return '${minutes.toInt()} m';
      } else {
        return '${minutes.toStringAsFixed(1)} m';
      }
    } else {
      final hours = totalSeconds / 3600;
      if (hours % 1 == 0) {
        return '${hours.toInt()} h';
      } else {
        return '${hours.toStringAsFixed(1)} h';
      }
    }
  }

  /// Formats a Duration into a verbose format
  /// Examples:
  /// - 30 seconds -> "30 seconds"
  /// - 1 minute -> "1 minute"
  /// - 2 minutes 30 seconds -> "2 minutes 30 seconds"
  static String formatVerbose(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);

    final parts = <String>[];

    if (hours > 0) {
      parts.add('$hours ${hours == 1 ? 'hour' : 'hours'}');
    }

    if (minutes > 0) {
      parts.add('$minutes ${minutes == 1 ? 'min' : 'mins'}');
    }

    if (seconds > 0 || parts.isEmpty) {
      parts.add('$seconds ${seconds == 1 ? 'sec' : 'secs'}');
    }

    return parts.join(' ');
  }
}
