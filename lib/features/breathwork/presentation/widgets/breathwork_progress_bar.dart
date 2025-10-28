import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:ai_breathing_app/features/breathwork/presentation/providers/breathwork_session_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BreathworkProgressBar extends ConsumerStatefulWidget {
  const BreathworkProgressBar({super.key});

  @override
  ConsumerState<BreathworkProgressBar> createState() =>
      _BreathworkProgressBarState();
}

class _BreathworkProgressBarState extends ConsumerState<BreathworkProgressBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  DateTime? _sessionStartTime;
  bool _isRunning = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sessionState = ref.watch(breathworkSessionProvider);
    final customColors = Theme.of(context).extension<AppCustomColors>()!;
    final textStyle = Theme.of(context).textTheme.bodyLarge!;

    if (sessionState.isOngoing && !_isRunning) {
      _isRunning = true;
      _sessionStartTime = DateTime.now().subtract(sessionState.elapsedTime);
    } else if (!sessionState.isOngoing && _isRunning) {
      _isRunning = false;
    }

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        Duration elapsedTime;
        if (_isRunning && _sessionStartTime != null) {
          elapsedTime = DateTime.now().difference(_sessionStartTime!);
        } else {
          elapsedTime = sessionState.elapsedTime;
        }

        final totalDuration = sessionState.totalDuration;
        final currentProgress = totalDuration.inMilliseconds > 0
            ? (elapsedTime.inMilliseconds / totalDuration.inMilliseconds).clamp(
                0.0,
                1.0,
              )
            : 0.0;

        final minutes = elapsedTime.inMinutes;
        final seconds = elapsedTime.inSeconds % 60;
        final timeText = sessionState.isCompleted || sessionState.isIdle
            ? ''
            : '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';

        return SizedBox(
          height: 24,
          child: ClipRRect(
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: double.infinity,
                  height: double.infinity,
                  color: customColors.backgroundNormal.withValues(alpha: 0.5),
                ),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final progressWidth =
                        constraints.maxWidth * currentProgress;

                    return Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        width: progressWidth,
                        height: double.infinity,
                        color: customColors.foregroundNormal,
                      ),
                    );
                  },
                ),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final progressBarWidth =
                        constraints.maxWidth * currentProgress;

                    return Stack(
                      alignment: Alignment.center,
                      children: [
                        Text(
                          timeText,
                          style: textStyle.copyWith(
                            color: customColors.foregroundWeak,
                          ),
                        ),
                        Builder(
                          builder: (context) {
                            final textPainter = TextPainter(
                              text: TextSpan(text: timeText, style: textStyle),
                              textDirection: TextDirection.ltr,
                            )..layout();

                            final textWidth = textPainter.width;
                            final containerWidth = constraints.maxWidth;
                            final textStartX = (containerWidth - textWidth) / 2;
                            final offset = 1.0;
                            final adjustedProgressWidth =
                                progressBarWidth - offset;

                            final revealedWidth =
                                adjustedProgressWidth > textStartX
                                ? (adjustedProgressWidth - textStartX).clamp(
                                    0.0,
                                    textWidth,
                                  )
                                : 0.0;

                            return ClipRect(
                              clipper: _SimpleTextClipper(revealedWidth),
                              child: Text(
                                timeText,
                                style: textStyle.copyWith(
                                  color: customColors.backgroundStrong,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SimpleTextClipper extends CustomClipper<Rect> {
  final double revealedWidth;

  _SimpleTextClipper(this.revealedWidth);

  @override
  Rect getClip(Size size) {
    return Rect.fromLTWH(
      0,
      0,
      revealedWidth.clamp(0.0, size.width),
      size.height,
    );
  }

  @override
  bool shouldReclip(covariant _SimpleTextClipper oldClipper) =>
      oldClipper.revealedWidth != revealedWidth;
}
