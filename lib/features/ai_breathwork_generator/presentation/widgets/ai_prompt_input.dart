import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:ai_breathing_app/features/ai_breathwork_generator/domain/entities/breathwork_generation_request.dart';
import 'package:ai_breathing_app/features/ai_breathwork_generator/presentation/providers/ai_breathwork_generator_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hugeicons/hugeicons.dart';

class AiPromptInput extends ConsumerWidget {
  const AiPromptInput({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final customColors = Theme.of(context).extension<AppCustomColors>()!;
    return Container(
      decoration: BoxDecoration(
        color: customColors.backgroundNormal,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.fromLTRB(0, 12, 0, 2),
      child: Column(
        children: [
          TextField(
            style: TextStyle(
              color: customColors.foregroundStrong,
              fontSize: 14,
            ),
            maxLines: 2,
            keyboardType: TextInputType.multiline,
            decoration: InputDecoration(
              hintText: 'Type your prompt here...',
              hintStyle: TextStyle(color: customColors.foregroundFaint),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
            onChanged: (value) {
              // Handle input changes
            },
          ),
          Divider(color: customColors.backgroundWeak.withValues(alpha: 0.5)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: HugeIcon(icon: HugeIcons.strokeRoundedAiMic),
                onPressed: () {},
              ),
              IconButton(
                icon: HugeIcon(icon: HugeIcons.strokeRoundedNavigation03),
                onPressed: () {
                  ref
                      .read(aiBreathworkGeneratorProvider.notifier)
                      .generateBreathwork(
                        BreathworkGenerationRequest(
                          prompt: 'Quiero unos ejercicios para dejar de fumar ',
                          targetDuration: '3 minutes',
                          difficulty: 'expert',
                          goal: null,
                        ),
                      );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
