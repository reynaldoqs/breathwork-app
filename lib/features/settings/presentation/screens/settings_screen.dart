import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:ai_breathing_app/common/widgets/atoms/gap.dart';
import 'package:ai_breathing_app/common/widgets/molecules/molecules.dart';
import 'package:ai_breathing_app/core/providers/auth_provider.dart';
import 'package:ai_breathing_app/core/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:light_dark_theme_toggle/light_dark_theme_toggle.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final customColors = Theme.of(context).extension<AppCustomColors>()!;
    final isLightMode = ref.watch(themeModeProvider) == ThemeMode.light;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        // leading: IconButton(
        //   icon: const HugeIcon(icon: HugeIcons.strokeRoundedArrowLeft01),
        //   onPressed: () => context.pop(),
        // ),
      ),
      body: authState.user == null
          ? Text(
              "there is no user",
              style: Theme.of(context).textTheme.displayMedium,
            )
          : SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                children: [
                  MenuSection(
                    children: [
                      MenuItem(
                        title: "Reynaldo Quispe Sanchez",
                        subtitle: authState.user!.email,
                        customIcon: CircleAvatar(
                          backgroundImage: AssetImage(
                            "assets/images/placeholders/user_01.png",
                          ),
                          radius: 28,
                        ),
                        onActionPressed: () => context.go('/settings'),
                      ),
                    ],
                  ),
                  Gap(24),
                  MenuSection(
                    title: "Configuration",
                    description: "Customize your experience",
                    children: [
                      MenuItem(
                        title: "Notifications",
                        icon: HugeIcons.strokeRoundedNotification01,
                        customAction: Switch(
                          value: false,
                          onChanged: (value) {},
                          trackOutlineWidth: WidgetStateProperty.all(0),
                        ),
                      ),
                      MenuItem(
                        title: isLightMode ? "Dark Mode" : "Light Mode",
                        icon: HugeIcons.strokeRoundedMoon,
                        customAction: LightDarkThemeToggle(
                          value: isLightMode,
                          onChanged: (value) {
                            final themeMode = value
                                ? ThemeMode.light
                                : ThemeMode.dark;
                            ref
                                .read(themeModeProvider.notifier)
                                .setTheme(themeMode);
                          },
                          size: 22,
                          color: customColors.foregroundStrong,
                        ),
                      ),
                    ],
                  ),
                  Gap(24),
                  MenuSection(
                    title: "Voices",
                    description: "Use headphones for better experience",
                    children: [
                      RadioItem<String>(title: "Female", value: "female"),
                      RadioItem<String>(title: "Male", value: "male"),
                    ],
                  ),
                  Gap(24),
                  MenuSection(
                    title: "Voice prompts",
                    children: [
                      RadioItem<String>(
                        title: "Inhale - Hold - Exhale",
                        value: "inhale_hold_exhale",
                      ),
                      RadioItem<String>(
                        title: "In - Hold - Out",
                        value: "inhale_hold_out",
                      ),
                      RadioItem<String>(
                        title: "Breathe In - Hold - Breathe Out",
                        value: "inhale_hold_out",
                      ),
                    ],
                  ),
                  Gap(24),
                  MenuSection(
                    title: "Volume",
                    children: [
                      Slider(
                        value: 0.5,
                        onChanged: (value) {},
                        activeColor: customColors.foregroundStrong,
                        inactiveColor: customColors.backgroundWeak,
                        divisions: 10,
                      ),
                    ],
                  ),
                  Gap(24),
                  MenuSection(
                    title: "Account",
                    titleColor: customColors.coral,
                    children: [
                      MenuItem(
                        title: "Logout",
                        icon: HugeIcons.strokeRoundedUserRemove01,
                        onActionPressed: () =>
                            ref.read(authProvider.notifier).signOut(),
                      ),
                    ],
                  ),
                ],
              ),
            ),
    );
  }
}
