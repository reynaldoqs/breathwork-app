import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:ai_breathing_app/common/utils/breathwork_icon_helper.dart';
import 'package:ai_breathing_app/common/utils/duration_formatter.dart';
import 'package:ai_breathing_app/common/widgets/atoms/breathwork_pattern_painter.dart';
import 'package:ai_breathing_app/common/widgets/atoms/gap.dart';
import 'package:flutter/material.dart';
import 'package:ai_breathing_app/core/domain/entities/breathwork.dart';
import 'package:hugeicons/hugeicons.dart';

class BreathworkItem extends StatelessWidget {
  final Breathwork breathwork;
  final VoidCallback onTap;
  const BreathworkItem({
    super.key,
    required this.breathwork,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<AppCustomColors>()!;
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: customColors.backgroundNormal,
        ),
        child: Row(
          children: [
            HugeIcon(
              icon: BreathworkHelper.getIconForType(breathwork.type),
              color: BreathworkHelper.getColorForType(
                breathwork.type,
                customColors,
              ),
              size: 20,
            ),
            Gap(12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    breathwork.name,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: customColors.foregroundStrong,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Gap(4),
                  Text(
                    breathwork.description,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: customColors.foregroundFaint,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Gap(12),
            Column(
              children: [
                BreathworkPatternPainter(
                  breathwork: breathwork,
                  color: customColors.foregroundFaint,
                  width: 36,
                  height: 8,
                  strokeWidth: 2.5,
                ),
                Gap(4),
                Text(
                  DurationFormatter.formatVerbose(breathwork.totalDuration),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: customColors.foregroundFaint,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Gap(8),
            HugeIcon(
              icon: HugeIcons.strokeRoundedArrowRight01,
              color: customColors.foregroundFaint,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}
