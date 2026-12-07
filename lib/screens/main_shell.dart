import 'package:flutter/material.dart';
import 'package:fit_track/screens/discover_screen.dart';
import 'package:fit_track/screens/home_screen.dart';
import 'package:fit_track/screens/profile_screen.dart';
import 'package:fit_track/screens/progress_screen.dart';
import 'package:fit_track/theme/app_theme.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  void _navigateToTab(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: _buildBody(),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildBody() {
    return IndexedStack(
      index: _currentIndex,
      children: [
        HomeScreen(onNavigateTab: _navigateToTab),
        DiscoverScreen(onNavigateTab: _navigateToTab),
        ProgressScreen(onNavigateTab: _navigateToTab),
        ProfileScreen(onNavigateTab: _navigateToTab),
      ],
    );
  }

  Widget _buildBottomNavBar() {
    const items = [
      (Icons.home_outlined, Icons.home_rounded, 'Home'),
      (Icons.explore_outlined, Icons.explore_rounded, 'Discover'),
      (Icons.bar_chart_outlined, Icons.bar_chart_rounded, 'Progress'),
      (Icons.person_outline_rounded, Icons.person_rounded, 'Profile'),
    ];

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.borderFaint)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            children: List.generate(items.length, (index) {
              final (icon, activeIcon, label) = items[index];
              final isSelected = _currentIndex == index;
              return Expanded(
                child: InkWell(
                  onTap: () => _navigateToTab(index),
                  borderRadius: BorderRadius.circular(14),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          isSelected ? activeIcon : icon,
                          size: 22,
                          color: isSelected
                              ? AppColors.kineticLime
                              : AppColors.textMuted,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          label,
                          style: AppTextStyles.bodySm.copyWith(
                            fontSize: 11,
                            fontWeight:
                                isSelected ? FontWeight.w700 : FontWeight.w500,
                            color: isSelected
                                ? AppColors.kineticLime
                                : AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
