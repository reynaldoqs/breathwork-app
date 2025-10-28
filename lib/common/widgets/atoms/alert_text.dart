import 'package:flutter/material.dart';

class AlertText extends StatelessWidget {
  const AlertText({super.key, this.text});

  final String? text;

  @override
  Widget build(BuildContext context) {
    if (text == null) return const SizedBox.shrink();
    return Text(
      text ?? '',
      style: Theme.of(
        context,
      ).textTheme.bodySmall?.copyWith(color: Colors.redAccent),
    );
  }
}
