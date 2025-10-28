import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:ai_breathing_app/features/onboarding/presentation/widgets/molecules/onboarding_actions.dart';
import 'package:ai_breathing_app/features/onboarding/presentation/widgets/molecules/onboarding_slide_view.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:story/story.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/onboarding_provider.dart';

class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  void _signup(BuildContext context) {
    context.push('/signup');
  }

  void _login(BuildContext context) {
    context.push('/signin');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final slidesAsync = ref.watch(onboardingSlidesProvider);
    final customColors = Theme.of(context).extension<AppCustomColors>()!;
    return slidesAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, st) => Center(child: Text('Error: $e')),
      data: (items) {
        return Scaffold(
          body: SafeArea(
            child: Stack(
              children: [
                StoryPageView(
                  itemBuilder: (context, _, storyIndex) {
                    final item = items[storyIndex];
                    return OnboardingSlideView(
                      key: ValueKey(storyIndex),
                      slide: item,
                    );
                  },
                  storyLength: (_) => items.length,
                  pageLength: 1,
                  backgroundColor: Theme.of(context).cardColor,
                  indicatorVisitedColor: customColors.foregroundNormal,
                  indicatorUnvisitedColor: customColors.backgroundWeak,
                  onPageLimitReached: () {},
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: OnboardingActions(
                    onLogin: () => _login(context),
                    onSignup: () => _signup(context),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
