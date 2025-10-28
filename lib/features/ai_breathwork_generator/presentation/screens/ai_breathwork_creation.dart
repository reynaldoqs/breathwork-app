import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:ai_breathing_app/common/widgets/molecules/breathwork_item.dart';
import 'package:ai_breathing_app/common/widgets/molecules/main_app_bar.dart';
import 'package:ai_breathing_app/features/ai_breathwork_generator/presentation/providers/ai_breathwork_generator_provider.dart';
import 'package:ai_breathing_app/features/ai_breathwork_generator/presentation/widgets/ai_placeholder.dart';
import 'package:ai_breathing_app/features/ai_breathwork_generator/presentation/widgets/ai_prompt_input.dart';
import 'package:ai_breathing_app/features/breathwork/presentation/providers/breathwork_session_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class AiBreathworkCreationScreen extends ConsumerWidget {
  const AiBreathworkCreationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final creationState = ref.watch(aiBreathworkGeneratorProvider);

    final customColors = Theme.of(context).extension<AppCustomColors>()!;
    return Scaffold(
      appBar: MainAppBar(title: 'Create breathwork'),
      body: SafeArea(
        child: Column(
          children: [
            if (creationState.isLoading)
              const Center(child: CircularProgressIndicator()),
            if (creationState.generatedBreathwork != null)
              BreathworkItem(
                breathwork: creationState.generatedBreathwork!,
                onTap: () {
                  ref.read(breathworkSessionProvider.notifier).setSession([
                    creationState.generatedBreathwork!,
                  ]);
                  context.push('/breathwork');
                },
              ),
            // Main content area with centered message
            Expanded(child: AiPlaceholder(customColors: customColors)),
            // AI input at the bottom
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: AiPromptInput(),
            ),
          ],
        ),
      ),
    );
  }
}
