import 'package:ai_breathing_app/core/domain/entities/breathwork.dart';
import 'package:flutter/material.dart';

class BreathworkProgress extends StatelessWidget {
  const BreathworkProgress({
    super.key,
    required this.breathworks,
    required this.color,
    this.height = 4,
    this.spacing = 4,
  });

  final List<Breathwork> breathworks;
  final Color color;
  final double height;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    if (breathworks.isEmpty) {
      return const SizedBox.shrink();
    }

    if (breathworks.length == 1) {
      return Container(
        height: height,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(height / 2),
        ),
      );
    }

    return Row(
      children: List.generate(
        breathworks.length * 2 - 1,
        (index) {
          if (index.isOdd) {
            return SizedBox(width: spacing);
          }

          return Expanded(
            child: Container(
              height: height,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(height / 2),
              ),
            ),
          );
        },
      ),
    );
  }
}
