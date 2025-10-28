import 'package:ai_breathing_app/core/domain/entities/breathwork.dart';
import 'package:flutter/material.dart';

class BreathworkPatternPainter extends StatelessWidget {
  final Breathwork breathwork;
  final Color color;
  final double width;
  final double height;
  final double strokeWidth;

  const BreathworkPatternPainter({
    super.key,
    required this.breathwork,
    required this.color,
    this.width = 60,
    this.height = 40,
    this.strokeWidth = 2,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: CustomPaint(
        size: Size(width, height),
        painter: _BreathworkPatternCustomPainter(
          phases: breathwork.phases,
          color: color,
          strokeWidth: strokeWidth,
        ),
      ),
    );
  }
}

class _BreathworkPatternCustomPainter extends CustomPainter {
  final List<BreathingPhase> phases;
  final Color color;
  final double strokeWidth;

  _BreathworkPatternCustomPainter({
    required this.phases,
    required this.color,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final totalDuration = phases.fold<int>(
      0,
      (sum, phase) => sum + phase.duration,
    );

    if (totalDuration == 0) return;

    final path = Path();
    double currentX = 0;
    double currentY = size.height / 2;

    path.moveTo(currentX, currentY);

    for (int i = 0; i < phases.length; i++) {
      final phase = phases[i];

      final durationMultiplier = phase.phase == BreathworkPhase.hold
          ? 1.5
          : 1.0;
      final adjustedDuration = phase.duration * durationMultiplier;
      final phaseWidth = (adjustedDuration / totalDuration) * size.width;

      switch (phase.phase) {
        case BreathworkPhase.inhale:
          final endY = size.height * 0.1;
          path.lineTo(currentX, endY);
          path.lineTo(currentX + phaseWidth, endY);
          currentY = endY;
          break;

        case BreathworkPhase.hold:
          path.lineTo(currentX + phaseWidth, currentY);
          break;

        case BreathworkPhase.exhale:
          final endY = size.height * 0.9;
          if (i > 0 && phases[i - 1].phase == BreathworkPhase.inhale) {
            final transitionWidth = phaseWidth * 0.2;
            path.lineTo(currentX + transitionWidth, currentY);
            currentX += transitionWidth;
          }
          path.lineTo(currentX, endY);
          path.lineTo(currentX + phaseWidth, endY);
          currentY = endY;
          break;

        case BreathworkPhase.completed:
        case BreathworkPhase.ready:
          path.lineTo(currentX + phaseWidth, currentY);
          break;
      }

      currentX += phaseWidth;
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_BreathworkPatternCustomPainter oldDelegate) {
    return oldDelegate.phases != phases ||
        oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
