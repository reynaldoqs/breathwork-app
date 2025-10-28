import 'package:flutter/material.dart';

enum AppTagVariant { premium, new_, popular, featured }

class AppTag extends StatelessWidget {
  const AppTag({
    super.key,
    required this.label,
    this.variant = AppTagVariant.new_,
  });

  final String label;
  final AppTagVariant variant;

  Color _getColor() {
    switch (variant) {
      case AppTagVariant.premium:
        return const Color(0xFFFFD700); // Gold
      case AppTagVariant.new_:
        return const Color(0xFF4CAF50); // Green
      case AppTagVariant.popular:
        return const Color(0xFFFF6B6B); // Red
      case AppTagVariant.featured:
        return const Color(0xFF6B4A9A); // Purple
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _getColor();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      decoration: BoxDecoration(
        border: Border.all(color: color, width: 1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
