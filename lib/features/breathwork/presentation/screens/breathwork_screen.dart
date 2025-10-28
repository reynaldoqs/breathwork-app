import 'package:ai_breathing_app/common/widgets/atoms/atoms.dart';
import 'package:ai_breathing_app/features/breathwork/presentation/widgets/breathwork_controls.dart';
import 'package:ai_breathing_app/features/breathwork/presentation/widgets/breathwork_feedback_listener.dart';
import 'package:ai_breathing_app/features/breathwork/presentation/widgets/breathwork_header.dart';
import 'package:ai_breathing_app/features/breathwork/presentation/widgets/breathwork_information.dart';
import 'package:ai_breathing_app/features/breathwork/presentation/widgets/breathwork_progress_bar.dart';
import 'package:ai_breathing_app/features/breathwork/presentation/widgets/breathwork_circle_animation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BreathworkScreen extends ConsumerWidget {
  const BreathworkScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {
    return Scaffold(
      body: GradientBackground(
        variant: GradientVariant.sweepCircular,
        child: SafeArea(
          child: Column(
            children: [
              const BreathworkProgressBar(),
              const Gap(16),
              const BreathworkHeader(),
              const Expanded(child: BreathworkCircleAnimation()),
              const BreathworkInformation(),
              const Gap(16),
              const BreathworkFeedbackListener(child: BreathworkControls()),
              const Gap(16),
            ],
          ),
        ),
      ),
    );
  }
}
