import 'package:flutter/material.dart';

class AppCustomColors extends ThemeExtension<AppCustomColors> {
  final Color backgroundStrong;
  final Color backgroundNormal;
  final Color backgroundWeak;
  final Color backgroundFaint;
  final Color foregroundStrong;
  final Color foregroundNormal;
  final Color foregroundWeak;
  final Color foregroundFaint;

  final Color mauve;
  final Color sage;
  final Color blueDust;
  final Color amber;
  final Color coral;

  final Color success;
  final Color warning;
  final Color error;
  final Color info;

  final List<Color> mainGradient;

  const AppCustomColors({
    required this.backgroundStrong,
    required this.backgroundNormal,
    required this.backgroundWeak,
    required this.backgroundFaint,
    required this.foregroundStrong,
    required this.foregroundNormal,
    required this.foregroundWeak,
    required this.foregroundFaint,
    required this.mauve,
    required this.sage,
    required this.blueDust,
    required this.amber,
    required this.coral,
    required this.success,
    required this.warning,
    required this.error,
    required this.info,
    required this.mainGradient,
  });

  @override
  AppCustomColors copyWith({
    Color? backgroundStrong,
    Color? backgroundNormal,
    Color? backgroundWeak,
    Color? backgroundFaint,
    Color? foregroundStrong,
    Color? foregroundNormal,
    Color? foregroundWeak,
    Color? foregroundFaint,
    Color? mauve,
    Color? sage,
    Color? blueDust,
    Color? amber,
    Color? coral,
    Color? success,
    Color? warning,
    Color? error,
    Color? info,
    List<Color>? mainGradient,
  }) {
    return AppCustomColors(
      backgroundStrong: backgroundStrong ?? this.backgroundStrong,
      backgroundNormal: backgroundNormal ?? this.backgroundNormal,
      backgroundWeak: backgroundWeak ?? this.backgroundWeak,
      backgroundFaint: backgroundFaint ?? this.backgroundFaint,
      foregroundStrong: foregroundStrong ?? this.foregroundStrong,
      foregroundNormal: foregroundNormal ?? this.foregroundNormal,
      foregroundWeak: foregroundWeak ?? this.foregroundWeak,
      foregroundFaint: foregroundFaint ?? this.foregroundFaint,
      mauve: mauve ?? this.mauve,
      sage: sage ?? this.sage,
      blueDust: blueDust ?? this.blueDust,
      amber: amber ?? this.amber,
      coral: coral ?? this.coral,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      error: error ?? this.error,
      info: info ?? this.info,
      mainGradient: mainGradient ?? this.mainGradient,
    );
  }

  @override
  AppCustomColors lerp(ThemeExtension<AppCustomColors>? other, double t) {
    if (other is! AppCustomColors) return this;
    return AppCustomColors(
      backgroundStrong: Color.lerp(
        backgroundStrong,
        other.backgroundStrong,
        t,
      )!,
      backgroundNormal: Color.lerp(
        backgroundNormal,
        other.backgroundNormal,
        t,
      )!,
      backgroundWeak: Color.lerp(backgroundWeak, other.backgroundWeak, t)!,
      backgroundFaint: Color.lerp(backgroundFaint, other.backgroundFaint, t)!,
      foregroundStrong: Color.lerp(
        foregroundStrong,
        other.foregroundStrong,
        t,
      )!,
      foregroundNormal: Color.lerp(
        foregroundNormal,
        other.foregroundNormal,
        t,
      )!,
      foregroundWeak: Color.lerp(foregroundWeak, other.foregroundWeak, t)!,
      foregroundFaint: Color.lerp(foregroundFaint, other.foregroundFaint, t)!,
      mauve: Color.lerp(mauve, other.mauve, t)!,
      sage: Color.lerp(sage, other.sage, t)!,
      blueDust: Color.lerp(blueDust, other.blueDust, t)!,
      amber: Color.lerp(amber, other.amber, t)!,
      coral: Color.lerp(coral, other.coral, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      error: Color.lerp(error, other.error, t)!,
      info: Color.lerp(info, other.info, t)!,
      mainGradient: List<Color>.from(
        List.generate(
          mainGradient.length,
          (index) =>
              Color.lerp(mainGradient[index], other.mainGradient[index], t)!,
        ),
      ),
    );
  }
}
