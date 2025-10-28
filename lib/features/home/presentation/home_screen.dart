import 'package:ai_breathing_app/common/widgets/atoms/app_button.dart';
import 'package:ai_breathing_app/common/widgets/atoms/atoms.dart';
import 'package:ai_breathing_app/common/widgets/atoms/gap.dart';
import 'package:ai_breathing_app/common/widgets/atoms/gradient_background.dart';
import 'package:ai_breathing_app/common/widgets/molecules/breathwork_item.dart';
import 'package:ai_breathing_app/common/widgets/molecules/breathwork_task.dart';
import 'package:ai_breathing_app/features/home/presentation/widgets/ai_banner.dart';
import 'package:ai_breathing_app/features/breathwork/presentation/providers/breathwork_session_provider.dart';
import 'package:ai_breathing_app/core/domain/entities/breathwork.dart';
import 'package:ai_breathing_app/features/home/presentation/widgets/home_section.dart';
import 'package:ai_breathing_app/features/home/presentation/widgets/home_welcome.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final breathwork1 = Breathwork(
  id: '1',
  type: BreathworkType.rectangle,
  name: 'Rectangle meditation',
  description:
      'Rectangle meditation for something else there is a lorem ipsion loren qieh oru then a feli ',
  phases: [
    BreathingPhase(phase: BreathworkPhase.inhale, duration: 3),
    BreathingPhase(phase: BreathworkPhase.exhale, duration: 4),
    BreathingPhase(phase: BreathworkPhase.inhale, duration: 3),
    BreathingPhase(phase: BreathworkPhase.exhale, duration: 4),
    BreathingPhase(phase: BreathworkPhase.inhale, duration: 2),
    BreathingPhase(phase: BreathworkPhase.exhale, duration: 4),
    BreathingPhase(phase: BreathworkPhase.inhale, duration: 2),
    BreathingPhase(phase: BreathworkPhase.exhale, duration: 4),
    BreathingPhase(phase: BreathworkPhase.inhale, duration: 1),
    BreathingPhase(phase: BreathworkPhase.exhale, duration: 4),
  ],
);

final breathwork2 = Breathwork(
  id: '2',
  type: BreathworkType.square,
  name: 'Square meditation',
  description: 'Square meditation for something',
  phases: [
    BreathingPhase(phase: BreathworkPhase.inhale, duration: 3),
    BreathingPhase(phase: BreathworkPhase.hold, duration: 3),
    BreathingPhase(phase: BreathworkPhase.exhale, duration: 4),
    BreathingPhase(phase: BreathworkPhase.hold, duration: 3),
    BreathingPhase(phase: BreathworkPhase.inhale, duration: 4),
    BreathingPhase(phase: BreathworkPhase.exhale, duration: 4),
  ],
  goal: 'Relax',
  difficulty: 1,
  repetitions: 2,
);

final breathwork3 = Breathwork(
  id: '3',
  type: BreathworkType.triangle,
  name: 'Triangle meditation',
  description: 'Triangle meditation for something',
  phases: [
    BreathingPhase(phase: BreathworkPhase.inhale, duration: 3),
    BreathingPhase(phase: BreathworkPhase.exhale, duration: 4),
    BreathingPhase(phase: BreathworkPhase.inhale, duration: 4),
  ],
  goal: 'Relax',
  difficulty: 1,
  repetitions: 2,
);

final breathwork4 = Breathwork(
  id: '4',
  type: BreathworkType.wave,
  name: 'Wave meditation',
  description: 'Wave meditation for something',
  phases: [
    BreathingPhase(phase: BreathworkPhase.inhale, duration: 3),
    BreathingPhase(phase: BreathworkPhase.exhale, duration: 4),
    BreathingPhase(phase: BreathworkPhase.inhale, duration: 4),
  ],
  goal: 'Relax',
  difficulty: 1,
  repetitions: 2,
);

final breathwork5 = Breathwork(
  id: '5',
  type: BreathworkType.custom,
  name: 'Custom meditation',
  description: 'Custom meditation for something',
  phases: [
    BreathingPhase(phase: BreathworkPhase.inhale, duration: 3),

    BreathingPhase(phase: BreathworkPhase.exhale, duration: 4),
    BreathingPhase(phase: BreathworkPhase.inhale, duration: 4),
  ],
  goal: 'Relax',
  difficulty: 1,
  repetitions: 2,
);

final breathwork6 = Breathwork(
  id: '6',
  type: BreathworkType.ai,
  name: 'AI meditation',
  description: 'AI meditation for something',
  phases: [
    BreathingPhase(phase: BreathworkPhase.inhale, duration: 3),
    BreathingPhase(phase: BreathworkPhase.exhale, duration: 4),
    BreathingPhase(phase: BreathworkPhase.inhale, duration: 4),
  ],
  goal: 'Relax',
  difficulty: 1,
  repetitions: 2,
);

class HomeScreen extends ConsumerWidget {
  HomeScreen({super.key});
  final List<Breathwork> breathworks = [
    breathwork1,
    breathwork2,
    breathwork3,
    breathwork4,
    breathwork5,
    breathwork6,
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final widgets = [
      BreathworkTask(),
      BreathworkTask(colorScheme: BreathworkTaskColorScheme.secondary),
      BreathworkTask(colorScheme: BreathworkTaskColorScheme.tertiary),
    ];
    final sectionPadding = EdgeInsets.symmetric(horizontal: 16);
    return Scaffold(
      body: GradientBackground(
        variant: GradientVariant.topRightToBottom,
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
            child: Column(
              children: [
                HomeWelcome(),
                Gap(32),
                HomeSection(
                  title: 'Today Tasks',
                  infoPadding: EdgeInsets.symmetric(horizontal: 16),
                  child: CarouselSlider(
                    items: widgets.map((w) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8.0,
                        ), // 👈 space between cards
                        child: w,
                      );
                    }).toList(),
                    options: CarouselOptions(
                      height: 170,
                      padEnds: false, // no extra padding at start/end
                      enlargeCenterPage: false, // disables centering behavior
                      enableInfiniteScroll:
                          false, // keeps natural scroll limits
                      initialPage: 0, // starts at the first card
                    ),
                  ),
                ),
                Gap(32),
                HomeSection(
                  padding: sectionPadding,
                  title: 'AI Breathwork',
                  child: AiBanner(
                    onPressed: () {
                      context.push('/ai-breathwork-creation');
                    },
                  ),
                ),
                Gap(32),
                HomeSection(
                  padding: sectionPadding,
                  title: 'Breathworks',
                  description: 'Explore different types of breathworks',
                  child: Column(
                    children: [
                      BreathworkItem(
                        breathwork: breathwork1,
                        onTap: () {
                          ref
                              .read(breathworkSessionProvider.notifier)
                              .setSession([breathwork1, breathwork2]);
                          context.push('/breathwork');
                        },
                      ),
                      Gap(12),
                      BreathworkItem(
                        breathwork: breathwork2,
                        onTap: () {
                          ref
                              .read(breathworkSessionProvider.notifier)
                              .setSession([breathwork2]);
                          context.push('/breathwork');
                        },
                      ),
                      Gap(12),
                      BreathworkItem(
                        breathwork: breathwork3,
                        onTap: () {
                          ref
                              .read(breathworkSessionProvider.notifier)
                              .setSession([breathwork3]);
                          context.push('/breathwork');
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
