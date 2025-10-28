import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';

class MainScaffold extends StatelessWidget {
  const MainScaffold(this.navigationShell, {super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<AppCustomColors>()!;
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: navigationShell.currentIndex,
        items: [
          _buildNavItem(HugeIcons.strokeRoundedHome01, 0, customColors),
          _buildNavItem(HugeIcons.strokeRoundedCalendar03, 1, customColors),
          _buildNavItem(HugeIcons.strokeRoundedChart01, 2, customColors),
          _buildSettingsItem(3, customColors),
        ],
        onTap: _onTap,
        backgroundColor: customColors.backgroundStrong,
        showSelectedLabels: false,
        showUnselectedLabels: false,
      ),
    );
  }

  Color _getIconColor(int index, AppCustomColors customColors) =>
      navigationShell.currentIndex == index
      ? customColors.foregroundStrong
      : customColors.foregroundWeak;

  BottomNavigationBarItem _buildNavItem(
    List<List<dynamic>> icon,
    int index,

    AppCustomColors customColors,
  ) {
    return BottomNavigationBarItem(
      icon: HugeIcon(
        icon: icon,
        size: 22,
        color: _getIconColor(index, customColors),
      ),
      label: '',
    );
  }

  BottomNavigationBarItem _buildSettingsItem(
    int index,
    AppCustomColors customColors,
  ) {
    final isSelected = navigationShell.currentIndex == index;

    return BottomNavigationBarItem(
      icon: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected
                ? customColors.foregroundStrong
                : Colors.transparent,
            width: 1,
          ),
        ),
        child: CircleAvatar(
          backgroundImage: AssetImage("assets/images/placeholders/user_01.png"),
          radius: 14,
        ),
      ),
      label: '',
    );
  }

  void _onTap(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }
}
