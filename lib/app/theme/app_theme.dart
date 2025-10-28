import 'package:ai_breathing_app/app/theme/app_custom_styles.dart';
import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    colorScheme:
        ColorScheme.fromSeed(
          seedColor: AppColors.seedLight,
          brightness: Brightness.light,
        ).copyWith(
          primary: AppColors.primary,
          secondary: AppColors.secondary,
          tertiary: AppColors.tertiary,
          surface: AppColors.foregroundStrong,
        ),
    visualDensity: VisualDensity.adaptivePlatformDensity,
    textTheme: GoogleFonts.interTightTextTheme(ThemeData.light().textTheme),
    splashFactory: NoSplash.splashFactory,
    extensions: [
      const AppCustomColors(
        backgroundStrong: AppColors.foregroundStrong,
        backgroundNormal: AppColors.foregroundNormal,
        backgroundWeak: AppColors.foregroundWeak,
        backgroundFaint: AppColors.foregroundFaint,
        foregroundStrong: AppColors.backgroundStrong,
        foregroundNormal: AppColors.backgroundNormal,
        foregroundWeak: AppColors.backgroundWeak,
        foregroundFaint: AppColors.backgroundFaint,
        mauve: AppColors.softMauve,
        sage: AppColors.softMint,
        blueDust: AppColors.lightDustyBlue,
        amber: AppColors.paleAmber,
        coral: AppColors.warmCoral,
        success: AppColors.successLight,
        warning: AppColors.warningLight,
        error: AppColors.errorLight,
        info: AppColors.infoLight,
        mainGradient: [
          AppColors.purpleTopLight,
          AppColors.purpleMiddleLight,
          AppColors.purpleBottomLight,
        ],
      ),
    ],
  );

  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    colorScheme:
        ColorScheme.fromSeed(
          seedColor: AppColors.seed,
          brightness: Brightness.dark,
        ).copyWith(
          primary: AppColors.primary,
          secondary: AppColors.secondary,
          tertiary: AppColors.tertiary,
          surface: AppColors.backgroundStrong,
        ),
    visualDensity: VisualDensity.adaptivePlatformDensity,
    textTheme: GoogleFonts.interTightTextTheme(ThemeData.dark().textTheme),
    splashFactory: NoSplash.splashFactory,
    extensions: [
      const AppCustomColors(
        backgroundStrong: AppColors.backgroundStrong,
        backgroundNormal: AppColors.backgroundNormal,
        backgroundWeak: AppColors.backgroundWeak,
        backgroundFaint: AppColors.backgroundFaint,
        foregroundStrong: AppColors.foregroundStrong,
        foregroundNormal: AppColors.foregroundNormal,
        foregroundWeak: AppColors.foregroundWeak,
        foregroundFaint: AppColors.foregroundFaint,
        mauve: AppColors.deepMauve,
        sage: AppColors.mutedSage,
        blueDust: AppColors.dustyBlueGray,
        amber: AppColors.warmAmber,
        coral: AppColors.fadedCoralRed,
        success: AppColors.successDark,
        warning: AppColors.warningDark,
        error: AppColors.errorDark,
        info: AppColors.infoDark,
        mainGradient: [
          AppColors.purpleTopDark,
          AppColors.purpleMiddleDark,
          AppColors.purpleBottomDark,
        ],
      ),
    ],
  );
}
