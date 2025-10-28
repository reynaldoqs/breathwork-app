import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:ai_breathing_app/common/widgets/atoms/atoms.dart';
import 'package:ai_breathing_app/core/domain/entities/breathwork.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

enum BreathworkTaskColorScheme { primary, secondary, tertiary }

class BreathworkTask extends StatelessWidget {
  const BreathworkTask({
    super.key,
    this.colorScheme = BreathworkTaskColorScheme.primary,
  });

  final BreathworkTaskColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<AppCustomColors>()!;
    final theme = Theme.of(context);
    final textStyles = theme.textTheme;
    return Container(
      width: double.infinity,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: _color(theme).withValues(alpha: 0.14),
        gradient: LinearGradient(
          colors: _colors(theme),
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
      ),
      child: Column(
        children: [
          _header(customColors, theme),
          Gap(8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Text(
                  "Progress",
                  style: textStyles.bodySmall?.copyWith(
                    color: customColors.foregroundFaint,
                  ),
                ),
                Spacer(),
                Text(
                  "45%",
                  style: textStyles.bodySmall?.copyWith(
                    color: customColors.foregroundNormal,
                  ),
                ),
              ],
            ),
          ),
          Gap(4),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _progress(_color(theme)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Text(
                  "Something",
                  style: textStyles.bodySmall?.copyWith(
                    color: customColors.foregroundFaint,
                  ),
                ),
                Spacer(),
                Row(
                  children: [
                    HugeIcon(
                      icon: HugeIcons.strokeRoundedCalendar04,
                      size: 14,
                      color: customColors.foregroundFaint,
                    ),
                    Gap(4),
                    Text(
                      "Mar 1, 2025",
                      style: textStyles.bodySmall?.copyWith(
                        color: customColors.foregroundFaint,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Color> _colors(ThemeData theme) {
    switch (colorScheme) {
      case BreathworkTaskColorScheme.primary:
        return [
          theme.colorScheme.primary.withValues(alpha: 0.2),
          theme.colorScheme.primary.withValues(alpha: 0.9),
          theme.colorScheme.primary.withValues(alpha: 0.2),
        ];
      case BreathworkTaskColorScheme.secondary:
        return [
          theme.colorScheme.secondary.withValues(alpha: 0.2),
          theme.colorScheme.secondary.withValues(alpha: 0.9),
          theme.colorScheme.secondary.withValues(alpha: 0.2),
        ];
      case BreathworkTaskColorScheme.tertiary:
        return [
          theme.colorScheme.tertiary.withValues(alpha: 0.2),
          theme.colorScheme.tertiary.withValues(alpha: 0.9),
          theme.colorScheme.tertiary.withValues(alpha: 0.2),
        ];
    }
  }

  Color _color(ThemeData theme) {
    switch (colorScheme) {
      case BreathworkTaskColorScheme.primary:
        return theme.colorScheme.primary;
      case BreathworkTaskColorScheme.secondary:
        return theme.colorScheme.secondary;
      case BreathworkTaskColorScheme.tertiary:
        return theme.colorScheme.tertiary;
    }
  }

  BreathworkProgress _progress(Color color) {
    return BreathworkProgress(
      breathworks: [
        Breathwork(
          id: '1',
          type: BreathworkType.rectangle,
          name: 'Rectangle meditation',
          description:
              'Rectangle meditation for something else there is a lorem ipsion loren qieh oru then a feli ',
          phases: [
            BreathingPhase(phase: BreathworkPhase.inhale, duration: 3),
            BreathingPhase(phase: BreathworkPhase.exhale, duration: 4),
            BreathingPhase(phase: BreathworkPhase.inhale, duration: 1),
            BreathingPhase(phase: BreathworkPhase.exhale, duration: 4),
          ],
        ),
        Breathwork(
          id: '2',
          type: BreathworkType.rectangle,
          name: 'Rectangle meditation',
          description:
              'Rectangle meditation for something else there is a lorem ipsion loren qieh oru then a feli ',
          phases: [
            BreathingPhase(phase: BreathworkPhase.inhale, duration: 3),
            BreathingPhase(phase: BreathworkPhase.exhale, duration: 4),
            BreathingPhase(phase: BreathworkPhase.inhale, duration: 1),
            BreathingPhase(phase: BreathworkPhase.exhale, duration: 4),
          ],
        ),
        Breathwork(
          id: '3',
          type: BreathworkType.rectangle,
          name: 'Rectangle meditation',
          description:
              'Rectangle meditation for something else there is a lorem ipsion loren qieh oru then a feli ',
          phases: [
            BreathingPhase(phase: BreathworkPhase.inhale, duration: 3),
            BreathingPhase(phase: BreathworkPhase.exhale, duration: 4),
            BreathingPhase(phase: BreathworkPhase.inhale, duration: 1),
            BreathingPhase(phase: BreathworkPhase.exhale, duration: 4),
          ],
        ),
      ],
      color: color,
    );
  }

  Row _header(AppCustomColors customColors, ThemeData theme) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(12),
                Row(
                  children: [
                    Text(
                      "Relax Breathwork",
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: customColors.foregroundNormal,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Gap(6),
                Text(
                  "This is an example of a long description lorem ip ston hie quen to mauqe se che ",
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: customColors.foregroundFaint,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
        Gap(16),
        IconButton(
          onPressed: () {},
          icon: HugeIcon(
            icon: HugeIcons.strokeRoundedMoreVerticalCircle01,
            color: customColors.foregroundNormal,
            size: 20,
          ),
        ),
      ],
    );
  }
}
