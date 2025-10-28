import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:ai_breathing_app/common/widgets/atoms/gap.dart';
import 'package:ai_breathing_app/common/widgets/atoms/gradient_text.dart';
import 'package:flutter/material.dart';

class HomeWelcome extends StatelessWidget {
  const HomeWelcome({super.key});

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<AppCustomColors>()!;
    return Column(
      children: [
        CircleAvatar(
          backgroundImage: AssetImage("assets/images/placeholders/user_01.png"),
          radius: 26,
        ),
        Gap(2),
        GradientText(text: 'Welcome Carlos'),
        Text(
          'Explore different types of breathworks',
          style: Theme.of(
            context,
          ).textTheme.titleSmall?.copyWith(color: customColors.foregroundFaint),
        ),
      ],
    );
  }
}
