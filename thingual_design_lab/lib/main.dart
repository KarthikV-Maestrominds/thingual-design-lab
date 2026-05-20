import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_text_styles.dart';
import 'core/theme/app_spacing.dart';
import 'showcase/screens/index.dart';

void main() {
  runApp(const ThingualDesignLab());
}

class ThingualDesignLab extends StatelessWidget {
  const ThingualDesignLab({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Thingual Design Lab',
      theme: AppTheme.darkTheme(),
      debugShowCheckedModeBanner: false,
      home: const DesignLabHome(),
    );
  }
}

class DesignLabHome extends StatefulWidget {
  const DesignLabHome({super.key});

  @override
  State<DesignLabHome> createState() => _DesignLabHomeState();
}

class _DesignLabHomeState extends State<DesignLabHome> {
  int _selectedIndex = 0;

  final List<({String label, IconData icon, Widget screen})> _tabs = [
    (
      label: 'Buttons',
      icon: Icons.touch_app,
      screen: const ButtonGalleryScreen(),
    ),
    (label: 'Colors', icon: Icons.palette, screen: const ColorShowcaseScreen()),
    (
      label: 'Typography',
      icon: Icons.text_fields,
      screen: const TypographyShowcaseScreen(),
    ),
    (
      label: 'Surfaces',
      icon: Icons.layers,
      screen: const SurfaceGalleryScreen(),
    ),
    (
      label: 'Motion',
      icon: Icons.animation,
      screen: const MotionPlaygroundScreen(),
    ),
    (label: 'VFX', icon: Icons.auto_awesome, screen: const VfxShowcaseScreen()),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ink,
      body: Row(
        children: [
          // Sidebar Navigation
          NavigationRail(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) {
              setState(() => _selectedIndex = index);
            },
            backgroundColor: AppColors.slate900,
            selectedIconTheme: const IconThemeData(
              color: AppColors.vividCyan,
              size: 24,
            ),
            unselectedIconTheme: const IconThemeData(
              color: AppColors.textTertiary,
              size: 24,
            ),
            destinations: _tabs
                .map(
                  (tab) => NavigationRailDestination(
                    icon: Icon(tab.icon),
                    selectedIcon: Icon(tab.icon),
                    label: Text(tab.label, style: AppTextStyles.labelSmall),
                  ),
                )
                .toList(),
          ),
          // Main Content
          Expanded(
            child: Column(
              children: [
                // Top Bar
                Container(
                  height: 72,
                  decoration: BoxDecoration(
                    color: AppColors.slate900,
                    border: Border(
                      bottom: BorderSide(
                        color: AppColors.borderDefault,
                        width: 1,
                      ),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xl,
                    ),
                    child: Row(
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Thingual Design Lab',
                              style: AppTextStyles.headingLarge,
                            ),
                            Text(
                              _tabs[_selectedIndex].label,
                              style: AppTextStyles.bodySmallSecondary,
                            ),
                          ],
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.lg,
                            vertical: AppSpacing.md,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.slate800,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: AppColors.borderDefault,
                              width: 1,
                            ),
                          ),
                          child: Text(
                            'v0.1.0',
                            style: AppTextStyles.labelSmall,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Content Area
                Expanded(child: _tabs[_selectedIndex].screen),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
