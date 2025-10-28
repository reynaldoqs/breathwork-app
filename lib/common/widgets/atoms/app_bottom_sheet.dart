import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:ai_breathing_app/common/widgets/atoms/gap.dart';
import 'package:flutter/material.dart';
import 'package:smooth_sheets/smooth_sheets.dart';

class AppBottomSheet {
  static Future<T?> show<T>({
    required BuildContext context,
    required Widget child,
    double initialSnap = 0.5,
    double maxSnap = 1.0,
    bool isDismissible = true,
    Color? backgroundColor,
    BorderRadius? borderRadius,
    required String title,
    String? subtitle,
  }) {
    final customColors = Theme.of(context).extension<AppCustomColors>()!;

    return Navigator.of(context).push<T>(
      ModalSheetRoute(
        swipeDismissible: isDismissible,
        builder: (context) => Sheet(
          snapGrid: SheetSnapGrid(
            snaps: [SheetOffset(initialSnap), SheetOffset(maxSnap)],
          ),
          decoration: MaterialSheetDecoration(
            size: SheetSize.fit,
            color: backgroundColor ?? customColors.foregroundStrong,
            borderRadius:
                borderRadius ??
                const BorderRadius.vertical(top: Radius.circular(8)),
            clipBehavior: Clip.antiAlias,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                color: customColors.backgroundNormal,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        if (subtitle != null) Gap(4),
                        if (subtitle != null)
                          Text(
                            subtitle,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: customColors.backgroundWeak),
                          ),
                      ],
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.close),
                      color: customColors.backgroundNormal,
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
                ),
              ),
              Divider(
                color: customColors.foregroundFaint.withValues(alpha: 0.4),
              ),
              child,
            ],
          ),
        ),
      ),
    );
  }
}
